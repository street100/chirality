---
element: E349
slug: pool-map-one-writer-per
title: `pool-map`, one writer per pool, and the pool's kind in its porttype
design: arcs/parts/shrednet-SN4.md
status: audited
updated: 2026-11-19
---

# E349 SPEC: `pool-map`, one writer per pool, and the pool's kind in its porttype

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/shrednet-SN4.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

## 1. Deliverable

- **After this runs:** `pool-create` makes a `(Pool n)` whose memfd is born
  `MFD_CLOEXEC | MFD_ALLOW_SEALING | MFD_NOEXEC_SEAL`, allocated over `[0, n)`,
  mapped, then sealed `SEAL | SHRINK | GROW | FUTURE_WRITE` (read back 55), so its
  creator is its one writer; `pool-rw-create` makes a `(PoolRw n)` by the same
  body sealed `SEAL | SHRINK` (read back 35), the kind a compositor maps
  read-write, with `pool-rw-write`, `pool-rw-read` and `pool-rw-close` routed to
  the built bodies; and `pool-map` maps a held `Fd` `PROT_READ` `MAP_SHARED` as a
  `(PoolView n)` only when `fstatfs` reads `TMPFS_MAGIC`, `F_GET_SEALS` succeeds
  with `F_SEAL_SHRINK` and a write bit, `st_size` equals `n`, and the receiver's
  own `fallocate(fd, 0, 0, n)` succeeds, in that order, answering the five-arm
  `PoolMapR` with the `Fd` on every arm. `pool-view-read` is `nb-pool-read`;
  `pool-view-close` unmaps and zeroes nothing. The window path's six demo files
  move to `PoolRw`. A native judge in Phase 148 runs it, with 24 compiler
  mutants (26 once `E267` has landed) and seven lib-only mutants.
- **Chosen shape:** Shape A with K2 (design §5,
  `docs/arcs/parts/shrednet-SN4.md:455-473`): a porttype of its own for the view,
  its read on `pool-read`'s body under a second crossing row, a close that only
  unmaps; the pool's kind carried by a second porttype `(porttype PoolRw (n I64))`,
  fixed by which creator ran, `Pool` the hardened kind and the unmarked one
  (question 21, `:617`). Seal sets and the order are SN-02's and the decision's
  (`docs/decisions/decision-pool-seal-kind.md` §5): 23 after the creator's map
  for `Pool`, 3 for `PoolRw`. Five arms in declaration order (`:235-238`); the
  tests in the order of question 2 (`:598`). One element (`:712-720`).
- **Non-goals:** no loader element for a `data`-kinded porttype index (question
  20); no resize of `PoolRw` (`native-window/W3`, question 26); no lent typestate
  (`concurrency/CC4`, question 25); no kind on the `Fd` (question 23) or on the
  view (question 27); no change to `pool-close`'s zeroing (`shrednet/SN7`,
  question 11); no refined offset surface over the reads (`memory-discipline/M15`,
  question 12); no named constructors in hand TAL (`E300`, question 13); no
  fallback creator word for kernels before 6.3 (question 17); no gate over two
  processes (`E357`'s bus pair, rows B1 to B5); no strict-overcommit staging (design, "Parts no row
  reaches").

## 2. What the code forces

Re-read 2026-11-19 at HEAD `2b96cd31`. `lib/`, `prog/compiler.prog` and
`bin/chirality-bin` are unchanged since the audit's `bd99aa28`
(`git diff --stat bd99aa28..HEAD` over them is empty, and the working tree holds
no edit under `lib/`), so the audit's line numbers into `sys.chiral`, the
manifest, `crossing-wraps.chiral` and `pool.port` hold. The binary is `efb42830`
(2,150,776 B, `c0cdbb64`). `E199` and `E339` are audited and unbuilt; their rows
here cite their SPECs by anchor, since their lines move when they land. Audited
2026-11-19 at HEAD `c9d5a69d`: the same three paths unchanged since `bd99aa28`;
the working tree holds `E350`'s untracked `lib/prelude/route.chiral` and its
`run_phase 147` line, neither a file this SPEC edits. Citations into the design
are to its committed text at `3c06f3ef`.

**This run's scratch build** (measured, unpinned; scratchpad
`/tmp/claude-0/-workspace-chirality/74287982-7738-46f4-b880-89fe29afb9cc/scratchpad/b/`):
`git archive HEAD lib prog`, §3 step 2's `pool.port` faces appended, its TAL,
manifest, table and `sys-lib` edits applied verbatim, a compiler built from
`prog/compiler.prog` by `efb42830` through `tools/contain/contain.sh` (C1, 2,208,120
B, 683 MB peak, 10.6 s), and fixtures of step 1's shapes built by it and run:

| # | the run | result |
|---|---|---|
| D1 | `e120_pool_roundtrip.prog` over the scratch `lib/` on `efb42830` (B0) | exit 42 |
| D2 | defs reading and closing a `(PoolView 4096)`, writing and closing a `(PoolRw 4096)`, a five-arm case over `pool-map`, unreached from the entry, on `efb42830` (B1) | compile, no diagnostic |
| D3 | the seven check-refusal fixtures of step 1 on `efb42830` | six `load: type mismatch`; the omega-parameter `PoolRw` fixture `load: function parameter of a linear type at quantity omega -- a linear parameter must be declared (1 x T)`; B7's `1`-parameter form `load: linear binder usage mismatch` |
| D4 | row OK's shape on C1, the front end reading `st_blocks` of `/proc/<pid>/fd/<slot>` at each block (the write then ran before the first block) | exit 42, slot 3, 8 and 8 |
| D5 | `pool-map 4096` on C1 over `adopt-fd 0` with a pipe on stdin, `open-rw "/dev/null"`, `open-rw` of a FIFO under `/dev/shm`, `open-create` of a file under `/dev/shm`, `open-ro` of `/proc/self/fd/3` over a pool, and `pool-map 8192` on a 4096 pool | `kind`, `kind`, `kind`, `unsealed 1`, `err 9`, `size 4096` |
| D6 | KIND-POOL's shape on C1, the front end writing one byte through the path and growing it | `write=fail grow=fail`, exit 42 |
| D7 | KIND-RW's shape on C1 | `blocks=8 grow=ok shrink=fail write=ok`, the byte read back, `unsealed 35` |
| D8 | the staged compiler SW (four one-line `edit_def` calls, §4) built and the staged fixture run on it | `unsealed 49`, `unsealed 39`, `r 50 read-ok` |
| D9 | lib-only mutants ML1 and ML7 on `efb42830` | VIEW-CLOSE compiles; KIND-T5 compiles |

And the kernel, re-run through CPython `ctypes` at the TAL's numbers on this
sandbox's 6.12.109 (`vm.memfd_noexec` 0, `vm.overcommit_memory` 0), source
`/tmp/claude-0/-workspace-chirality/74287982-7738-46f4-b880-89fe29afb9cc/scratchpad/k/probe.py`:
flags 11 born 32; words 23, 17, 7, 18, 3, 2 read 55, 49, 39, 50, 35, 34; the
receiver's order answers `r`, `unsealed`, `unsealed`, `r`, `unsealed`,
`unsealed`; a seal before the map, the map `-1`; flags 3 and 23 read 23; flags
10 and 23 read 55 with `F_GETFD` 0; a FIFO under `/dev/shm` reads `0x01021994`
and the seal read `-22`; `/dev` reads `0x01021994`.

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| the faces, `lib/ports/pool.port:13-31` | K2's face and Shape A's after `pool-close` (`:31`), `Pool`'s text kept (design `:379-396`, `:221-233`) | D1, D2, D3 at HEAD: both faces load beside `Pool`, each kind refused at the other's seat | agrees |
| the creator, `nb-pool-create-t` (`lib/lowering/tal/sys.chiral:1329-1380`) | its body becomes `nb-pool-make (n, word)` with flag word 11, `nb-sys-fallocate` after `ftruncate`, `nb-sys-add-seals` after `mmap`; two wrappers (`:397-405`) | a 24-register body with flags at `:1339` and the memfd, ftruncate and mmap arms at `:1340-1361`, each failure to `nb-arena-fail` | agrees; the body is re-registered (§3 step 2), and D4 to D8 ran it |
| the arms of the map body | the map body about 100 lines (`:287-291`) | a `ti-tcase` arm has no join (`E339` SPEC §2, the decode row); `pm-err` is reached from six tests | **constrains:** six inline `pm-err` assemblies of three lines each; no helper, since each carries its own errno register. About 120 lines |
| the helpers' bodies, on `nb-sys-fstat-ino-t` and `nb-sys-fstatfs-type-t` (`sys.chiral:697-721`) and `E298`'s bounded `nb-sys-fcntl` (its SPEC `:242-272`) | four helpers, each bounding its fd to `[0, 2147483647]` (`:270-278`) | a value-in, rax-out `ti-sys`; `fstat-ino` reads byte 8 of a fresh 144-byte cell through `nb-cell-i64` | agrees: `nb-sys-fstat-size` is `fstat-ino`'s body at byte 48 with the bound. The reused `nb-sys-fstatfs-type` stays unbounded (design position table, the truncation row) |
| the pool block's comment, `sys.chiral:1312-1324` | not in the design | *"None of these bodies issue a raw ti-sys ... so NONE needs an E76 name-row"* (`:1315-1318`) | **constrains:** one sentence added naming the four helpers that do issue one and own a row, and the two bodies that do not |
| `sys-lib`, `sys.chiral:3063-3104` | eight entries (design size table) | `(cons nb-pool-close-t` at `:3077`, mid-list; `E199` and `E339` insert after `(cons nb-sock-recv-t` and `(cons nb-sock-send-fd-t` | agrees: eight entries after `(cons nb-pool-close-t`, the closing run on the last line gaining eight `)` |
| the E76 permits, `lib/lowering/tal/target-linux.manifest:20-75` | four rows, two names on 72, one more on 5 (`:746`) | rows share numbers already (0: `nb-sys-read`, `nb-sock-recv`, `nb-read-key`; 1: `nb-sys-write`, `nb-sock-send-go`); the last row `nb-sys-fstatfs-type 138` at `:74`; numbers at `LXSYSTBL64:17`, `:84`, `:297` | agrees: four rows after the `nb-sys-fstatfs-type` row, the closing run gaining four `)` |
| the table, `lib/lowering/tal/crossing-wraps.chiral:22-69` | seven rows after `pool-close` (`:747`) | `"pool-close"` at `:64`; three keys already share `nb-sys-close` (`:53-55`) | agrees |
| the entry stub (`lib/lowering/compile-emit.chiral:233-240`) | not in the design | `cw-entry-fn` forwards k parameters, k from the first call's argument count | agrees: `pool-map` forwards two, `(n, fd)`, the extern's order; the four `pool-rw-` and two view keys forward as their `Pool` twins |
| the staged creators (design `:490-499`) | each built from a scratch `lib/` whose `nb-pool-make-t` alone is edited | the seal word is a `ti-const` in the wrapper `nb-pool-create-t` (the design's own K2 body, `:397-399`); `edit_def` changes one line inside one def per call (`tools/test/open-ro.sh:57-81`) | **constrains:** one staged compiler SW serves every staged row: `nb-pool-create-t` computes its word as `n - 4096` (three one-line edits) and `nb-pool-make-t`'s creator `fallocate` becomes `(ti-const 9 0)` (one). Fixtures pick the word by the size (4113, 4103, 4114, 4119). One build where the design implied four. D8 ran it. The receiver under test stays the base one |
| the slot probe, `E339`'s `(fcntl 1 0 0)` (its SPEC §2, slot prediction) | slots predicted and checked free as `SN3`'s gate does (`:480`) | `E298` closes `nb-sys-fcntl` to `F_GETFD` and `F_SETFD` (its SPEC `:46-48`), so `F_DUPFD` answers `-22` once it lands | **constrains:** a probe is `(open-ro devnull)`, the lowest free slot by the open, closed by `(fd-close (adopt-fd p))`; `devnull` is `e106_drain_control.prog:21`'s NUL-terminated form. `F_GETFD` as `(fcntl p 1 0)`, kept by `E298`, in place of `fd-cloexec?` (`lib/protocol/term.chiral:188-193`), so no fixture imports `protocol/term` |
| where a fixture may consume a linear value | not in the design | measured: a linear binder consumed inside a plain `let`'s bound expression, or at an unrestricted argument (`+`, an `I64` parameter), is refused (`field binder usage mismatch`, `linear binder usage mismatch`) | **constrains:** fixtures consume a linear value at a `case` scrutinee, in `(let (1 x …))`, or at a `1` seat of a `=>` def; each arm discharges every handle |
| the creator's close, `nb-pool-close` (`sys.chiral:1444-1456`) | question 11, deferred | measured: a fixture that `pool-close`d before `pool-map` read zeros through the view (D8's first draft, `r 50 read-bad`) | agrees with question 11; every fixture closes its pool after its last view read |
| `/dev/null`'s route (design, the kind row, `:502-505`) | the SPEC pins whether `/dev/null` meets the `f_type` test or the seal read | `/dev` reads `0x01021994` here, so the seal read; another host's `/dev` may not | **constrains:** a FIFO under `/dev/shm` (checked tmpfs) reaches the seal read on any host and carries MR6; KIND-NULL's route is read off `/dev`'s magic by the front end and joins the red set of the mutant that cuts it (§4) |
| a pipe on the fixture's stdin (`:502`) | the front end's pipe | `gj-run`'s child inherits the judge's stdin (`lib/evidence/gate-judge.chiral:137-139`), a lines file whose kind depends on where it sits | **constrains:** KIND-PIPE runs through `gj-run-argv` as `/bin/sh -c 'true \| exec "$0"' <elf>`, `E339`'s FULL precedent |
| the dropped-`PoolRw` fixture (`:533-535`) | B7's form, a def dropping its `(1 p (PoolRw 4096))` parameter | the binder's own `1` refuses that whatever the type: ML7 (`PoolRw` re-declared a non-linear `data`) leaves it refused (D3, D9) | **constrains:** KIND-T5 is `(def drop (=> (PoolRw 4096) I64) (lam (p) 1))`, refused for the porttype's linearity, and ML7 turns it |
| the whole-word mutant (`:544`) | the seal word compared whole against 55 | the bit test is `(s & 2) * (s & 24) = 0`; a whole compare needs a constant and an inverted test, three lines | **constrains:** MR4 demands `GROW` in `SHRINK`'s place, one line, and reddens the same row (S18, a word holding `SHRINK` and `FUTURE_WRITE` alone) for the same fault: a bit demanded beyond the two the receiver needs |
| `E277`'s census (`prog/gate-dep-seat.chiral:398-407`; `tools/test/dep-seat.sh:64`) | fourteen seats, C13 and C14 (`:536-540`) | the walk reads files in `git ls-files lib prog` order and forms in file order, and `pool.port` puts `pool-rw-create` and then `pool-map` after `pool-create` | **constrains:** the census string reads `... pool-create.n=C11 pool-rw-create.n=C13 pool-map.n=C14 grid-new.n=C12 `, C13 and C14 between C11 and C12 |
| image bytes | not in the design | `sys-lib` is linked into every image (`E298` SPEC §2, the every-image row); C1's OK image is 82,296 B | **constrains:** the first agreement is `C2 == C3`, and step 2 re-pins Phase 58's corpus and Phase 61's `Q` as `E338`'s landing did (`c0cdbb64`). Phase 25's R6 compares a fixture's ELF under `E185_BASE_REV`'s binary with the candidate's (`tools/test/apply-word.sh:147`, its note `:49-53`), and E338's landing needed the follow-up `f61a5387` to move that pin to `c0cdbb64`; the pin names the landing commit, so it moves in a commit of its own right after step 2 (`E298` SPEC, the every-image row, names the same three pins) |
| the window path, question 24 | 22 type sites, 23 crossing names, one `pool-r` pattern (`:630-633`) | re-counted at HEAD, comments excluded: the same, the profiles' port lists at `profile-tomodachi.chiral:32` and `profile-node-render.chiral:15`; all six read `check OK` on `efb42830` today | agrees |
| names | every new name exact-free (questions 14, 20) | `grep -rlw` over `lib/`, `prog/`, `tools/` at HEAD, working tree included, of 31 words (the 29 definition sites below and the routines' string labels, each `-t` def covered by its label): none occurs | agrees |
| the hand map, `tools/syscall-map/syscall-map.py:143-156` | the pool entries edited (`:749`) | `"pool-create"` alone on `:146`; `"pool-close"` shares `:145` with `"fd-close"`; `E199` edits the `"sock-send-fd":` line, `:153` at HEAD (its SPEC reads `:152`), `E339` adds a line after it | agrees: `:146` rewritten and one new line after it, so no element edits another's text |
| `E298`'s reach rule (its SPEC `:383-402`, row R `:479`) | the seven keys raise R's count by seven; admissions for `pool-rw-write`, `pool-rw-close` and `pool-view-close`; `fallocate` 285 in the position table (`:763-777`) | the seal word reaches `fcntl` 72 argument 2 from `nb-pool-make`'s parameter 1, which each wrapper fills from a `ti-const`, so the key routines' own parameters never reach it; `nb-pool-map`'s parameters reach `fstatfs` 138, `fcntl` 72, `fstat` 5 and `fallocate` 285 at argument 0, `fallocate` argument 3 and `mmap` 9 arguments 1 and 4, none a pointer seat once 285 is in the table. `pool-map` and `pool-rw-create` reach `nb-sys-mmap` with the address a `ti-const 0`, as `pool-create` does (`E298` SPEC `:418-422`) | agrees; the text lands with whichever builds second (build-order rule 6) |
| `E267` (its SPEC `:229-247`) | a threaded-result row per second key on `nb-pool-read` | `thr-row "pool-read" "PoolReadR" "pr-r" (tt-bytes) 1 0`; `pvr-r` and `prwr-r` are `pr-r`'s layout | agrees; rule 6 |
| `E262` (its SPEC `:150-165`) | the seven keys as `kx-typed` rows and six pins in the leaf (`:787-792`) | `crossing-wraps` becomes `(kx-cross-pairs known-externs)` | agrees; rule 6 |
| the phase number | the next free | `run_phase` lines reach 135 at HEAD; the working copy adds `E350`'s 147, its build in flight (re-grepped by the audit at `c9d5a69d`); committed claims: 132 `E199`, 136 `E339`, 143 `E346`, 144 `E347`, 145 `E345`, 146 `E348` (`docs/elements/specs/E348-preserve-t1-SPEC.md:27`), 147 `E350` (`docs/elements/specs/E350-route-routers-decision-one-value-SPEC.md:22`, committed during this run at `4adbbe26`); `Phase 148`, `phase 148` and `run_phase 148` occur nowhere under `docs/`, `records/`, `.planning/`, `prog/` or `tools/`, working tree included | **constrains:** Phase 148, re-grepped at step 0 |
| the gate's form | native on `SN3`'s form (`:475-480`) | since 2026-10-03 every gate is chirality with a run mutant per row (`records/author-calls.md:545`, `:546`, `:549`); a judge is a raw `.chiral` module with no `extern` or `porttype` (`:698`), built by `tools/test/judge.sh:44-56` on `lib/evidence/gate-judge.chiral`; a front end may act on a running fixture through a FIFO on its stdin (`E298` SPEC `:371-374`, row G3) | agrees: judge `prog/gate-pool-map.chiral`, front end `tools/test/pool-map.sh`, fixtures under `tools/test/samples/e349/` (Phase 7 does not sweep them) |
| `vm.memfd_noexec` (design `:114-117`, question 17; T9) | flags 11 read 55 at every level (`:482-483`); MC1, `MFD_NOEXEC_SEAL` dropped, reads 23 | `LXMEMFDC:339-351`: with neither exec flag, a level of 1 or more adds `MFD_NOEXEC_SEAL` (`:341-342`), so the enforced level's `EACCES` (`:347-351`) is reached only by a word carrying `MFD_EXEC`. Measured by the audit through `ctypes` in a child pid namespace whose level it raised (`unshare -pf --mount-proc`, the sysctl being per pid namespace, `:338`): flags 3 born 0 and read 23 at level 0, born 32 and read 55 at levels 1 and 2; flags 11 born 32, read 55 at all three; flags 19 (`MFD_EXEC`) `EACCES` at level 2. FD-209's sentence that flags 3 fail `EACCES` at level 2 (`records/findings.md:6153`) misreads `:341` | **constrains:** MC1 is visible at level 0 alone and the same file as the base at 1 and 2. The front end reads the host's level into a `nxlevel` line; MC1's pinned set is [OK KIND-RW] at 0 and empty at 1 or 2, by impossibility (`records/author-calls.md:549`). Rows NX1 and NX2 run one fixture at each level above the host's in a child pid namespace, so the creator's level-independence is observed, not assumed (§4) |
| the helpers' fd bound (design position table, the truncation row) | the bound answers `-9` with no syscall past `2147483647` | measured by the audit through `ctypes` on this kernel: with `p` a sealed pool's memfd, `fstatfs`, `F_GET_SEALS`, `fstat`, `fallocate(…, 4096)` and a `PROT_READ` `MAP_SHARED` `mmap` at `2^32 + p` each reach `p` (`0x01021994`, 55, 4096, 0, mapped), each syscall taking the fd as 32 bits. So a forged `Fd` reaches the bounds, which §4's draft read as unstaged; the reused unbounded `fstatfs` passes it to the seal read, whose bound answers first | **constrains:** row FORGED, `err 9`; mutant MB drops the receiver's three bounds together, since each alone is backed by the next helper's, and FORGED then maps the pool (`r 55`). `nb-sys-add-seals`' bound has no row: its fd is `nb-sys-memfd`'s result |
| `vm.overcommit_memory` (design "Parts no row reaches") | not staged | one value for the machine with no namespace, so a phase that set it would move every other process; no row's expected value depends on it at 0 or 1 | agrees: named in §4's stated bound, with what holds at each value |
| `st_blocks` as the allocation observer (OK, SPARSE, KIND-RW, MC5, MR8) | `n / 512` per allocated page | a 4096-byte memfd allocates base pages when `/sys/kernel/mm/transparent_hugepage/shmem_enabled` and every `hugepages-*kB/shmem_enabled` hold no `always` or `force` (this host: `[never]`); under either a fault or `fallocate` may take a large folio and `st_blocks` reads more | **constrains:** precondition H, read by the front end beside P; where it fails, the `st_blocks` reads are a named precondition failure and every other read stands |
| the type mutants' needles in `pool.port` | `swap_line` on each extern's line | `swap_line` refuses a needle that occurs other than once in the file (`drop_line`'s rule, `tools/test/open-ro.sh:82-92`); `(1 p (Pool n))` occurs in `pool-write`, `pool-read` and `pool-close` | **constrains:** ML1 to ML4 name needles that hold once in step 2's `pool.port`: `(1 p (Pool n)) Unit)`, `(1 p (Pool n)) I64 Bytes`, `(1 p (PoolRw n)) I64 Bytes` (§4) |
| `crossing-wraps`' `"pool-create"` row comment, `:61` | not in the design | `; E122  size -> PoolR (memfd/ftruncate/mmap)` | **constrains:** the comment names the new order in step 2; no other unit edits that row |
| `E342`'s outside file (design question 14; `E342` SPEC Step 3 `:162-166`, Follow-on `:309-313`) | the 29 entries go in `E342`'s file, a revisit of `E342`'s SPEC where E349 lands first | `E342` seeds `E339`'s twelve alone and declines to seed names a row has not yet defined (`:55`); each shrednet row's SPEC lists its own names (`:309`). `E350` took that as a step of its own, in either order (`E350` SPEC Step 5). The Follow-on reads `pm-unsealed` as `pm` and `unsealed`, meeting no component word (`:312-313`); `E342`'s seventeen component words (`:149-155`) hold `seals` and not `unsealed`, and the mark exempts a name from the component check (`:215`) | **constrains:** step 4, this element's own commit in either order, no `E342` revisit; `pm-unsealed` takes mark `""`, the two `seals` defs `kernel-seal` (design question 14 reads three; §5 residue) |
| `E267` or `E262` landing after E349 | not in the design | MT1 and MT2 exist only once `thr-rows` does; MR10, MW4 and MW5 swap a wrapper name in `crossing-wraps.chiral`, which `E262` turns into a projection of `lib/lowering/tal/known-externs.chiral` (its SPEC `:163-165`); the wrapper names `"nb-pool-unmap"`, `"nb-pool-create"` and `"nb-pool-rw-create"` each occur once in either file, row texts carrying face types alone | **constrains:** the front end reads both states from the tree it runs on (`thr-rows` defined in `lib/lowering/upper/lower.chiral`; the leaf present) and hands them as lines; MT1 and MT2 run on the first, and the three swaps target the leaf on the second. Neither later landing edits Phase 148 |

- **Constraints carried into §3:** the creator re-registered; six inline
  `pm-err` assemblies; the pool block's comment amended; eight `sys-lib`
  entries, four manifest rows, seven table rows, each run counted on HEAD; one
  staged compiler SW by word `n - 4096`; slot probes by `open-ro`; linear values
  consumed at case scrutinees, `1`-lets and `1` seats; pools closed after the
  last view read; KIND-FIFO beside KIND-NULL, the latter's route read off `/dev`;
  KIND-PIPE through `/bin/sh`; KIND-T5 the omega form; MR4 for the whole-word
  compare; the census string's order; `C2 == C3` and the two re-pins; the hand
  map's lines; rule 6 for `E298`, `E267`, `E262`; Phase 148; Phase 25's pin in
  a commit after step 2; MC1 pinned by `vm.memfd_noexec`, rows NX1 and NX2;
  row FORGED and mutant MB for the fd bound;
  preconditions H beside P; ML1 to ML4's unique needles; the `"pool-create"`
  row comment; step 4 for `E342`'s file, `pm-unsealed` at mark `""`; the front
  end reading `E267`'s and `E262`'s states.
- **Refusals:** none. Every target admits Shape A with K2.

### Prior art

FD-209 (`records/findings.md:6132-6164`) and SN-02 (`records/shrednet.md:26-33`)
pin every reading the shape rests on, and the design's §2 carries them
(`:78-136`): the seal word on shmem alone (`LXMEMFDC:202-210`, `:306`), seals that
only add (`LXFGETSEALS:45`, `:48`), the write seals at a map
(`LXMEMFDC:375-382`, `LXFGETSEALS:166`), allocation by `fallocate`
(`LXSHMEMC:3561-3573`, `:2379-2383`), `vfs_fallocate` (`LXFSOPENC:246-347`). The
published receivers: systemd seals `SEAL|SHRINK|GROW|WRITE` after writing every
byte and journald demands the write seal before a `PROT_READ` `MAP_PRIVATE` map
(`SDMEMFDUTIL:92`, `:104`, `:126-147`; `SDJNATIVE:453`); libwayland reads
`F_SEAL_SHRINK` and `st_size >= size` and maps read-write (`WLSHMC:382-400`). No
published receiver tests the file system type or allocates before mapping
(FD-209, NOT FOUND). This element takes journald's order, allocate then
write-seal then map read-only, with `FUTURE_WRITE` in place of `WRITE` because its
creator keeps writing. `grep` of `records/findings.md` for `F_GET_SEALS`,
`MFD_ALLOW_SEALING`, `fallocate` and `wl_shm` finds FD-209 and FD-206 alone. No
new source is owed by this SPEC. The design's owed pins stay the orchestrator's
(`:647-655`): `fs/attr.c`'s `inode_newsize_ok`, Smithay's `pool.rs`, and the
probes, which this run re-ran (D1 to D9 and the kernel list above) and leaves
unpinned.

## 3. Change plan (ordered, commit-sized)

### Build order against E199, E339 and the units sharing text

| file | E349 | E199 | E339 |
|---|---|---|---|
| `lib/lowering/tal/sys.chiral` | `nb-pool-create-t`'s comment and body become `nb-pool-make-t`, with `nb-pool-create-t` and `nb-pool-rw-create-t` after it; six defs after `nb-pool-close-t`; the pool block's comment; eight entries after `(cons nb-pool-close-t` | `nb-sys-send-fd-t`'s head; two defs after `nb-sock-recv-t`; two entries after `(cons nb-sock-recv-t` | five defs after `nb-sock-send-fd-t`; five entries after `(cons nb-sock-send-fd-t` |
| `lib/lowering/tal/target-linux.manifest` | four rows after the `nb-sys-fstatfs-type` row | `nb-sock-send-rest` after the `nb-sock-recv` row | `nb-sys-recvmsg` after the `nb-sock-send-rest` row |
| `lib/lowering/tal/crossing-wraps.chiral` | seven rows after `"pool-close"` | one row after `"sock-recv"`; the header `:1-10` | one row after `"sock-send-fd"` |
| `lib/ports/pool.port`, `lib/ports/ports.chiral:18` | the header; two blocks after `pool-close`; the façade line | none | none |
| `lib/ports/sock.port` | none | `SendFdR` | `RecvFdR`, its extern, the note |
| `tools/syscall-map/syscall-map.py` | the `"pool-create":` line; one new line after it | the `"sock-send-fd":` line | one new line after it |
| `docs/definitions/syscall-map.md` | regenerated | regenerated | regenerated |

No def, row or comment is edited by two of them. What they share is the three
closing-paren runs (`sys-lib`'s last line, the manifest list's `(nil)` line, the
table's `nil` line), the regenerated doc and the line numbers (`E338` SPEC, its
build order). The rules, `E338`'s and `E339`'s carried:

1. **Anchors are names.** Every insertion point in step 2 is a named def, entry,
   row or line; a line number is the reading at `2b96cd31`. Step 0 re-reads each
   anchor on HEAD and moves line numbers only. No anchor of E349's is a def, row
   or line `E199` or `E339` adds or edits.
2. **Closing runs are counted on HEAD.** `sys-lib` gains eight `)`, the manifest
   list four, the table seven, over whatever HEAD's runs hold, matched `(cons`
   for `)` against the reader. Rows are found by name (`sys-check`'s `row-find`);
   no other unit adds these names, and 285 is no other unit's number.
3. **The pool block is E349's alone.** No other audited SPEC edits `nb-pool-create-t`,
   `nb-pool-close-t` or the block's comment. `E267` edits `nb-pool-read-t` and
   `nb-pool-write-t`'s bounds (its SPEC `:203-227`), which E349 leaves alone, and
   its comment on `crossing-wraps.chiral`'s `"pool-read"` row (`:52` there),
   which E349 does not touch.
4. **Builds are serial.** One lib-touching build in flight across the tree. The
   queue builds `E199`, then `E339`, then E349; E349 depends on neither, and a
   fixpoint reached on a base another unit has since landed on is re-run on HEAD
   before it lands. Between step 2's commit and the Phase 25 commit after it,
   Phase 25 reads red at R6, so no other image-moving unit lands in that window
   (`E267` SPEC, its order paragraph).
5. **The gate reads neither `E199`'s nor `E339`'s crossing.** E349's fixtures call
   `pool-create`, `pool-write`, `pool-read`, `pool-close`, the four `pool-rw-`
   crossings, `pool-map`, `pool-view-read`, `pool-view-close`, `open-ro`,
   `open-rw`, `open-create`, `adopt-fd`, `fd-close`, `fcntl` at `F_GETFD`, `read`
   and `print`. The other way, `E199`'s and `E339`'s fixtures call `pool-create`,
   `pool-write`, `pool-read` and `pool-close` and observe bytes, slot numbers and
   `F_GETFD`. E349 sets close-on-exec on the creator's own memfd slot, which
   neither reads: `E199` reads `F_GETFD` on a slot after the send closed it (`-9`)
   or after a refused send (`>= 0`), and `E339` on the received slot, which
   `MSG_CMSG_CLOEXEC` sets per slot. `pool-create` opens one descriptor as
   before, so no predicted slot moves, and its allocation and seals move no
   pinned red set of theirs (`E199` SPEC `:227-262`, `E339` SPEC §3 step 1).
   Their slot probes, `(fcntl 1 0 0)`, meet `E298`'s closed command table; that
   is theirs against `E298`, and E349's probes avoid it (§2).
6. **Whichever lands second carries the shared text.** With `E298`: the reach
   probe's position table gains `fallocate` 285 with no pointer seat; the
   admitted table gains the keys `pool-rw-write` and `pool-rw-close` for the
   `Pool`'s own mapping (`ti-bput`, and `munmap` 11 argument 0) beside
   `pool-write` and `pool-close`, and the key `pool-view-close` for `munmap` 11
   argument 0; row R's key count rises by seven (`E298` SPEC `:393-402`, `:479`).
   With `E267`: `thr-rows` gains `(thr-row "pool-view-read" "PoolViewReadR" "pvr-r"
   (tt-bytes) 1 0)` and `(thr-row "pool-rw-read" "PoolRwReadR" "prwr-r" (tt-bytes)
   1 0)`. With `E262`: the seven keys go into the leaf as
   `kx-typed` rows at `kf-cross`, each text the extern's face text from step 2,
   with pins for `PoolRw`, `PoolRwR`, `PoolRwReadR`, `PoolView`, `PoolMapR` and
   `PoolViewReadR`, and B0's row and pin counts rise by seven and six (`E262` SPEC
   `:150-162`). Where E349 lands first, each of those SPECs owes the text, and
   §5 states each change. Phase 148 follows either landing by itself (§2, the
   later-landing row). `E342`'s file is not shared text: step 4 carries it.

### Step 0: re-measure (writes nothing)
- **Anchors:** in `sys.chiral`, `(def nb-pool-create-t TIFn` with its comment
  opening `; nb-pool-create(size) -> PoolR: memfd -> ftruncate(size)`, `(def
  nb-pool-close-t TIFn`, `(def nb-drain-t TIFn` after it, `(cons nb-pool-close-t`
  once in `sys-lib`; in the manifest, the `nb-sys-fstatfs-type` row; in the
  table, the `"pool-close"` row; in `pool.port`, the `pool-close` extern; in
  `syscall-map.py`, the line holding `"pool-create":`. Each found once; line
  numbers move, nothing else.
- **States:** record whether `E199`, `E339`, `E298`, `E267`, `E262` and `E342`
  have landed, and take rule 6's branch for each and step 4's for `E342`.
- **Census:** `E277`'s `gds-twelve` on HEAD; a seat another unit added since
  this reading takes its walk-order place in step 2's string.
- **Names:** step 2's new names and labels occur nowhere under `lib/`, `prog/`
  or `tools/` (`grep -rlw`, §2's 31 words).
- **Phase number:** grep `tools/test/run-tests.sh` (HEAD and working copy),
  `docs/`, `records/`, `.planning/`, `prog/` and `tools/test/*.sh` for `run_phase
  148`, `Phase 148` and `phase 148`. A `run_phase 148` line, or a claim committed
  before this SPEC's, moves the gate to the next free number, and §4 follows it.
- **Baseline reading:** step 1's fixtures built by today's `bin/chirality-bin`
  over today's `lib/` each refuse (`load: unknown name pool-map`, or the first
  new name each meets; record the text). This is §4's baseline.
- **Window path:** the six files read `check OK` on today's binary (measured at
  `2b96cd31`); re-count their sites by the grep of §2.
- **Size:** S.

### Step 1: the fixtures
- **Target:** `tools/test/samples/e349/`, each root `(import "prelude/prelude")
  (import "ports/ports")` and a `(def compile-main (=> I64 I64) …)`, every arm of
  every case present and every handle discharged. The pool's bytes are `(str->bytes
  "pool bytes e349!")`, 16 bytes. A probe is `(open-ro devnull)` closed by
  `(fd-close (adopt-fd p))`, `devnull` as `prog/samples/e106_drain_control.prog:21`
  writes it, and a probe below 0 exits 3; a block is `(print (i64->str p))` then `(read 0 1)`. Bytes compare
  with `str-eq` over `bytes->str`. Each header states its rows, codes and why
  each discriminates, as `prog/samples/e127_sock_connect_err.prog:1-14` does.
  - `ok.chiral`, row OK (front end): probe `p`; `pool-create 4096` → `pool-r pl
    fd` (the memfd takes `p`); `cx = (fcntl p 1 0)`; block 1; `pool-write` the
    16 bytes at 0; `pool-map 4096 fd` → `pm-r s v f`; block 2; `pool-view-read v
    0 16` equals the 16 bytes; `pool-write pl 16 "Z"`; `pool-view-read 16 1`
    equals `"Z"`; `pool-view-close`; `pool-read pl 0 16` equals the 16 bytes;
    `pool-close`, `fd-close f`. Codes: 11 `cx` not 1, 12 `s` not 55, 13 the view's
    16 bytes wrong, 14 the later byte not seen through the view, 15 the pool's
    bytes not intact after the view's close, 21 `pm-kind`, 22 `pm-unsealed`, 23
    `pm-size`, 24 `pm-err`; 42 green; the arm is tested first, then 11 to 15 in
    order. The first block precedes every write, so its `st_blocks` reads the
    creator's allocation alone.
  - `sparse.chiral`, row SPARSE (front end, built by SW): `ok.chiral` at size
    4119 throughout (SW's word 23), the same codes.
  - `staged.chiral`, rows S17, S7, S18 and SRW (judge, built by SW): for each
    size 4113, 4103, 4114, `pool-create n`, `pool-map n fd`, and on `pm-r` the
    16 bytes written through the pool and read through the view before the view,
    the `Fd` and the pool close; then `pool-rw-create 4096` and `pool-map 4096`
    on its `Fd`. One line per row: `r <s> read-ok|read-bad`, `kind`, `unsealed
    <s>`, `size <z>` or `err <e>`; exit 0.
  - `size.chiral`, row SIZE (judge): `pool-create 4096`; `pool-map 8192`,
    `pool-map 2048` and `pool-map 0` on its `Fd`, a line each in the same form.
  - `kind-pipe.chiral`, `kind-null.chiral`, `kind-fifo.chiral`, `unsealed.chiral`,
    `nowrite.chiral`, rows KIND-PIPE, KIND-NULL, KIND-FIFO, UNSEALED, NOWRITE
    (judge): `pool-map 4096` over `adopt-fd 0`; over `adopt-fd` of `open-rw
    "/dev/null"`; of `open-rw "/dev/shm/chirality-e349-fifo"`; of `open-create
    "/dev/shm/chirality-e349-file"`; of `open-ro "/proc/self/fd/<p>"`, `p` a
    probed slot a `pool-create 4096` then takes, the pool closed after. One line
    each.
  - `kind-pool.chiral`, row KIND-POOL (front end): probe `p`; `pool-create 4096`;
    the 16 bytes written; block; `pool-read 0 16` equals the 16 bytes (31), byte
    20 reads 0 (32); 42 green.
  - `kind-rw.chiral`, row KIND-RW (front end): probe `p`; `pool-rw-create 4096`
    → `pool-rw-r pl fd`; block; `pool-rw-write` the 16 bytes at 0;
    `pool-rw-read 20 1` equals `"Z"` (41), `pool-rw-read 0 16` equals the 16
    bytes (43); `pool-rw-close`; `pool-map 4096 fd`: `pm-unsealed 35` green,
    `pm-r` 44 (the view closed), `pm-kind` 45, `pm-size` 46, `pm-err` 47, another
    seal word 48, the `Fd` closed on each; 42 green.
  - `forged.chiral`, row FORGED (judge): probe `p`; `pool-create 4096` (the
    memfd takes `p`); `pool-map 4096 (adopt-fd (+ 4294967296 p))`, an `Fd`
    whose low 32 bits name the pool's memfd. One line; the returned `Fd` closed
    (the kernel's `close` truncates it to `p`, so the pool's own `Fd` closes
    after it with an ignored `EBADF`), then the pool.
  - `nx.chiral`, rows NX1 and NX2 (judge, each run in a child pid namespace at
    one `vm.memfd_noexec` level): `pool-create 4096`, `pool-map 4096` on its
    `Fd`, the view, the `Fd` and the pool closed; then `pool-rw-create 4096`
    and `pool-map 4096` on its `Fd`. One line each in `staged.chiral`'s form;
    exit 0.
  - Seven check-refusal fixtures (judge): `view-write.chiral`, `(def bad (=> (1 v
    (PoolView 4096)) (Pool 4096)) (lam (v) (pool-write 4096 v 0 (str->bytes "x"))))`;
    `view-close.chiral`, a def closing a `(PoolView 4096)` with `pool-close`;
    `kind-t1.chiral`, a def taking `(1 p (Pool 4096))` applied to
    `pool-rw-create`'s pool; `kind-t2.chiral`, one taking `(1 p (PoolRw 4096))`
    applied to `pool-create`'s; `kind-t3.chiral`, `pool-write` on a `(PoolRw
    4096)` parameter returning `(Pool 4096)`; `kind-t4.chiral`, `pool-rw-write`
    on a `(Pool 4096)` returning `(PoolRw 4096)`; `kind-t5.chiral`, `(def drop (=>
    (PoolRw 4096) I64) (lam (p) 1))`. Each a trivial `compile-main`. Pinned
    diagnostics, D3: `load: type mismatch` for the first six, `load: function
    parameter of a linear type at quantity omega -- a linear parameter must be
    declared (1 x T)` for the seventh.
- **Size:** S, about 370 lines.

### Step 2: the kinds, the view, the floor, the rows, the callers (compiler source, one commit)
- **Target:** `lib/ports/pool.port`, `lib/ports/ports.chiral`,
  `lib/lowering/tal/sys.chiral`, `lib/lowering/tal/target-linux.manifest`,
  `lib/lowering/tal/crossing-wraps.chiral`, `tools/syscall-map/syscall-map.py`
  with `docs/definitions/syscall-map.md` regenerated, the six window files,
  `E277`'s four files, Phase 58's corpus and Phase 61's `Q`, and rule 6's branch
  text: one commit, since a commit that seals `pool-create` before the window
  path moves hands a write-sealed pool to the compositor, and one that adds two
  dependent seats before `E277`'s census moves turns Phase 74 red.
- **Change, `pool.port`:** the header (`:1-8`) becomes

  ```
  ; ports/pool: the sized shared-buffer registry, in two kinds, and the
  ; read-only view a receiver maps.
  ;
  ; The buffer supply carries its size in the port type (memory-model,
  ; target-tomodachi): (Pool 16384) and (Pool 4096) are different types, the
  ; bridge verifies the claim at the crossing, and a target can demand a bound.
  ; A pool's kind is its porttype, fixed by the creator that ran (E349,
  ; decision-pool-seal-kind). (Pool n) is sealed SEAL|SHRINK|GROW|FUTURE_WRITE
  ; after its creator maps it: its creator is its one writer, and a receiver
  ; maps it read-only. (PoolRw n) is sealed SEAL|SHRINK: a compositor maps it
  ; read-write, and a resize can grow it. (PoolView n) is a received descriptor
  ; mapped read-only.
  ;
  ; Depends on ports/fd: a pool's backing memfd comes back as a linear Fd, so
  ; PoolR cannot be stated without the descriptor cap.
  ```

  and after the `pool-close` extern:

  ```
  ; the window kind (E349): pool-rw-create runs pool-create's body sealed
  ; SEAL|SHRINK, read back 35. No write bit, so a compositor maps it read-write
  ; (libwayland's wl_shm); GROW clear, so a resize can grow it. pool-rw-write,
  ; pool-rw-read and pool-rw-close run pool-write's, pool-read's and
  ; pool-close's bodies over the same [base|size] witness. PoolRwR and
  ; PoolRwReadR are PoolR's and PoolReadR's layouts, tag 0, field for field.
  (porttype PoolRw (n I64))
  (data PoolRwR ((n I64)) (pool-rw-r (1 pool (PoolRw n)) (1 fd Fd)))
  (data PoolRwReadR ((n I64)) (prwr-r (bs Bytes) (1 p (PoolRw n))))
  (extern pool-rw-create (=> (w n I64) (PoolRwR n)))
  (extern pool-rw-write (-> (0 n I64) (=> (1 p (PoolRw n)) I64 Bytes (PoolRw n))))
  (extern pool-rw-read  (-> (0 n I64) (=> (1 p (PoolRw n)) I64 I64 (PoolRwReadR n))))
  (extern pool-rw-close (-> (0 n I64) (=> (1 p (PoolRw n)) Unit)))

  ; the receiver's view (E349): pool-map maps a held Fd PROT_READ MAP_SHARED
  ; only when fstatfs reads TMPFS_MAGIC, F_GET_SEALS succeeds with F_SEAL_SHRINK
  ; and a write seal (F_SEAL_WRITE or F_SEAL_FUTURE_WRITE), st_size equals n,
  ; and the receiver's own fallocate(fd, 0, 0, n) succeeds, tested in that
  ; order. No crossing writes a PoolView: the creator is the pool's one writer.
  ; pool-view-read is pool-read's body; pool-view-close unmaps and zeroes
  ; nothing. Every arm returns the Fd. Tags in declaration order: pm-r 0 (the
  ; seal word read, the view, the Fd), pm-kind 1 (no memfd on shmem), pm-unsealed
  ; 2 (SHRINK or both write bits clear), pm-size 3 (st_size other than n),
  ; pm-err 4 (n <= 0, or a syscall failed; the errno positive).
  (porttype PoolView (n I64))
  (data PoolMapR ((n I64))
    (pm-r        (seals I64) (1 view (PoolView n)) (1 fd Fd))
    (pm-kind     (1 fd Fd))
    (pm-unsealed (seals I64) (1 fd Fd))
    (pm-size     (size I64) (1 fd Fd))
    (pm-err      (errno I64) (1 fd Fd)))
  (data PoolViewReadR ((n I64)) (pvr-r (bs Bytes) (1 v (PoolView n))))
  (extern pool-map (=> (w n I64) (1 f Fd) (PoolMapR n)))
  (extern pool-view-read (-> (0 n I64) (=> (1 v (PoolView n)) I64 I64 (PoolViewReadR n))))
  (extern pool-view-close (-> (0 n I64) (=> (1 v (PoolView n)) Unit)))
  ```

- **Change, `ports.chiral:18`:** `;   ports/pool     sized shared buffers (Pool n)
  and (PoolRw n), the read-only (PoolView n) [needs ports/fd]`.
- **Change, `sys.chiral`, the creator:** the comment `:1326-1328` and the def
  `nb-pool-create-t` (`:1329-1380`) are replaced by the three defs below. The
  registers, constants, frames and shapes are the contract; the text below was
  applied verbatim in this run's scratch build and ran (D4 to D8), and the
  implementer still checks each closing run against the reader.

  ```
  ; nb-pool-make(size, word) -> PoolR: memfd (MFD_CLOEXEC|MFD_ALLOW_SEALING|
  ; MFD_NOEXEC_SEAL = 11) -> ftruncate(size) -> fallocate(0, size) -> mmap(size,
  ; PROT_READ|PROT_WRITE, MAP_SHARED) -> F_ADD_SEALS(word) -> box the [base|size]
  ; cell -> (pool-r cell fd). The seal follows the map: F_SEAL_FUTURE_WRITE refuses
  ; a writable map made after it and spares one made before (LXFGETSEALS:166), so
  ; the creator keeps its writer. The allocation precedes the seal, so no
  ; receiver's map of a tree pool charges or allocates a page. size<=0 or any
  ; crossing <0 -> nb-arena-fail. reg0 = size (the `w n` runtime arg), reg1 = the
  ; kind's seal word, a constant in each wrapper below and never a key's parameter.
  (def nb-pool-make-t TIFn
    (ti-fn "nb-pool-make" 2 23
      (t-seq (ti-const 2 0)
      (t-seq (ti-prim 3 (op-lei) 0 2)                     ; size <= 0 ?  (true=tag0)
        (ti-tcase 3 false
          (cons (pair (pair 0 nil)
            (t-seq (ti-const 4 -22)                       ; -EINVAL
            (t-seq (ti-call 5 "nb-arena-fail" (cons 4 nil))
              (ti-ret 5))))
          (cons (pair (pair 1 nil)
            (t-seq (ti-const 4 11)                        ; MFD_CLOEXEC|MFD_ALLOW_SEALING|MFD_NOEXEC_SEAL
            (t-seq (ti-call 5 "nb-sys-memfd" (cons 4 nil))           ; reg5 = fd
            (t-seq (ti-prim 6 (op-lti) 5 2)               ; fd < 0 ?
              (ti-tcase 6 false
                (cons (pair (pair 0 nil)
                  (t-seq (ti-call 7 "nb-arena-fail" (cons 5 nil)) (ti-ret 7)))
                (cons (pair (pair 1 nil)
                  (t-seq (ti-call 7 "nb-sys-ftruncate" (cons 5 (cons 0 nil)))   ; reg7 = rc
                  (t-seq (ti-prim 8 (op-lti) 7 2)         ; ftruncate < 0 ?
                    (ti-tcase 8 false
                      (cons (pair (pair 0 nil)
                        (t-seq (ti-call 9 "nb-arena-fail" (cons 7 nil)) (ti-ret 9)))
                      (cons (pair (pair 1 nil)
                        (t-seq (ti-call 9 "nb-sys-fallocate" (cons 5 (cons 0 nil)))   ; allocate [0, size)
                        (t-seq (ti-prim 10 (op-lti) 9 2)  ; fallocate < 0 ?
                          (ti-tcase 10 false
                            (cons (pair (pair 0 nil)
                              (t-seq (ti-call 11 "nb-arena-fail" (cons 9 nil)) (ti-ret 11)))
                            (cons (pair (pair 1 nil)
                              (t-seq (ti-const 11 3)      ; prot PROT_READ|PROT_WRITE
                              (t-seq (ti-const 12 1)      ; MAP_SHARED
                              (t-seq (ti-call 13 "nb-sys-mmap" (cons 2 (cons 0 (cons 11 (cons 12 (cons 5 (cons 2 nil)))))))   ; reg13 = base
                              (t-seq (ti-prim 14 (op-lti) 13 2)   ; base < 0 ?
                                (ti-tcase 14 false
                                  (cons (pair (pair 0 nil)
                                    (t-seq (ti-call 15 "nb-arena-fail" (cons 13 nil)) (ti-ret 15)))
                                  (cons (pair (pair 1 nil)
                                    (t-seq (ti-call 15 "nb-sys-add-seals" (cons 5 (cons 1 nil)))   ; the kind's word, after the map
                                    (t-seq (ti-prim 16 (op-lti) 15 2)   ; F_ADD_SEALS < 0 ?
                                      (ti-tcase 16 false
                                        (cons (pair (pair 0 nil)
                                          (t-seq (ti-call 17 "nb-arena-fail" (cons 15 nil)) (ti-ret 17)))
                                        (cons (pair (pair 1 nil)
                                          (t-seq (ti-const 17 16)   ; boxed cell len = 16
                                          (t-seq (ti-bnew 18 17)    ; reg18 = [base|size] cell
                                          (t-seq (ti-call 19 "nb-put-u64" (cons 18 (cons 2 (cons 13 nil))))   ; cell[0] := base
                                          (t-seq (ti-const 20 8)
                                          (t-seq (ti-call 21 "nb-put-u64" (cons 19 (cons 20 (cons 0 nil))))  ; cell[8] := size
                                          (t-seq (ti-cona 22 0 (cons 21 (cons 5 nil)))   ; (pool-r cell fd)  tag0
                                            (ti-ret 22))))))))
                                        nil))
                                        none))))
                                  nil))
                                  none))))))
                            nil))
                            none))))
                      nil))
                      none))))
                nil))
                none)))))
          nil))
          none)))))

  ; nb-pool-create(size) -> PoolR, the kind a receiver maps (E349): nb-pool-make
  ; at F_SEAL_SEAL|F_SEAL_SHRINK|F_SEAL_GROW|F_SEAL_FUTURE_WRITE = 23. Read back as
  ; 55 (MFD_NOEXEC_SEAL adds F_SEAL_EXEC, LXMEMFDC:476-477).
  (def nb-pool-create-t TIFn
    (ti-fn "nb-pool-create" 1 3
      (t-seq (ti-const 1 23)                              ; SEAL|SHRINK|GROW|FUTURE_WRITE
      (t-seq (ti-call 2 "nb-pool-make" (cons 0 (cons 1 nil)))
        (ti-ret 2)))))

  ; nb-pool-rw-create(size) -> PoolRwR, the kind a compositor maps read-write
  ; (E349): nb-pool-make at F_SEAL_SEAL|F_SEAL_SHRINK = 3, no write bit and GROW
  ; clear. Read back as 35. PoolRwR is PoolR's layout, tag 0, field for field.
  (def nb-pool-rw-create-t TIFn
    (ti-fn "nb-pool-rw-create" 1 3
      (t-seq (ti-const 1 3)                               ; SEAL|SHRINK
      (t-seq (ti-call 2 "nb-pool-make" (cons 0 (cons 1 nil)))
        (ti-ret 2)))))
  ```

- **Change, `sys.chiral`, the pool block's comment:** after `:1316`'s
  sentence, *"E349's four floor helpers after nb-pool-close (nb-sys-get-seals,
  nb-sys-add-seals, nb-sys-fstat-size, nb-sys-fallocate) each own one ti-sys and
  one E76 row; nb-pool-make, nb-pool-map and nb-pool-unmap issue none."*
- **Change, `sys.chiral`, after `nb-pool-close-t`:** the six defs below, before
  `nb-drain-t`.

  ```
  ; ── E349: the receiver's map of a held descriptor, and its four floor helpers ──
  ; Each helper owns one ti-sys and one E76 row, and answers -9 with no syscall for
  ; an fd outside [0, 2147483647], the bound E298 gives nb-sys-fcntl. nb-pool-map
  ; and nb-pool-unmap issue no ti-sys of their own (the E127 rule above).

  ; F_GET_SEALS: fcntl(fd, 1034, 0) -> the seal word, or -errno; -EINVAL on a file
  ; that carries no seal word (LXMEMFDC:306). nr 72 (LXSYSTBL64:84).
  (def nb-sys-get-seals-t TIFn
    (ti-fn "nb-sys-get-seals" 1 7
      (t-seq (ti-const 1 0)
      (t-seq (ti-prim 2 (op-lti) 0 1)                     ; fd < 0 ?  (true=tag0)
        (ti-tcase 2 false
          (cons (pair (pair 0 nil) (t-seq (ti-const 3 -9) (ti-ret 3)))
          (cons (pair (pair 1 nil)
            (t-seq (ti-const 4 2147483647)
            (t-seq (ti-prim 5 (op-lti) 4 0)               ; 2147483647 < fd ?  (true=tag0)
              (ti-tcase 5 false
                (cons (pair (pair 0 nil) (t-seq (ti-const 3 -9) (ti-ret 3)))
                (cons (pair (pair 1 nil)
                  (t-seq (ti-const 3 1034)                ; F_GET_SEALS
                  (t-seq (ti-sys 6 72 (cons 0 (cons 3 (cons 1 nil))))
                    (ti-ret 6))))
                nil))
                none))))
          nil))
          none)))))

  ; F_ADD_SEALS: fcntl(fd, 1033, word) -> 0 or -errno. The word is a constant in
  ; each pool wrapper (nb-pool-create 23, nb-pool-rw-create 3). nr 72.
  (def nb-sys-add-seals-t TIFn
    (ti-fn "nb-sys-add-seals" 2 8
      (t-seq (ti-const 2 0)
      (t-seq (ti-prim 3 (op-lti) 0 2)                     ; fd < 0 ?  (true=tag0)
        (ti-tcase 3 false
          (cons (pair (pair 0 nil) (t-seq (ti-const 4 -9) (ti-ret 4)))
          (cons (pair (pair 1 nil)
            (t-seq (ti-const 5 2147483647)
            (t-seq (ti-prim 6 (op-lti) 5 0)               ; 2147483647 < fd ?  (true=tag0)
              (ti-tcase 6 false
                (cons (pair (pair 0 nil) (t-seq (ti-const 4 -9) (ti-ret 4)))
                (cons (pair (pair 1 nil)
                  (t-seq (ti-const 4 1033)                ; F_ADD_SEALS
                  (t-seq (ti-sys 7 72 (cons 0 (cons 4 (cons 1 nil))))
                    (ti-ret 7))))
                nil))
                none))))
          nil))
          none)))))

  ; fstat(fd) -> st_size or -errno: a fresh 144-byte struct stat, st_size at byte
  ; 48, signed 64 bits (LXSTATH:92-93, :103). nr 5 (LXSYSTBL64:17).
  (def nb-sys-fstat-size-t TIFn
    (ti-fn "nb-sys-fstat-size" 1 12
      (t-seq (ti-const 1 0)
      (t-seq (ti-prim 2 (op-lti) 0 1)                     ; fd < 0 ?  (true=tag0)
        (ti-tcase 2 false
          (cons (pair (pair 0 nil) (t-seq (ti-const 3 -9) (ti-ret 3)))
          (cons (pair (pair 1 nil)
            (t-seq (ti-const 4 2147483647)
            (t-seq (ti-prim 5 (op-lti) 4 0)               ; 2147483647 < fd ?  (true=tag0)
              (ti-tcase 5 false
                (cons (pair (pair 0 nil) (t-seq (ti-const 3 -9) (ti-ret 3)))
                (cons (pair (pair 1 nil)
                  (t-seq (ti-const 3 144)
                  (t-seq (ti-bnew 6 3)
                  (t-seq (ti-bptr 7 6)
                  (t-seq (ti-sys 8 5 (cons 0 (cons 7 nil)))
                  (t-seq (ti-prim 9 (op-lti) 8 1)         ; fstat < 0 ?  (true=tag0)
                    (ti-tcase 9 false
                      (cons (pair (pair 0 nil) (ti-ret 8))
                      (cons (pair (pair 1 nil)
                        (t-seq (ti-const 10 48)
                        (t-seq (ti-call 11 "nb-cell-i64" (cons 6 (cons 10 nil)))   ; st_size
                          (ti-ret 11))))
                      nil))
                      none)))))))
                nil))
                none))))
          nil))
          none)))))

  ; fallocate(fd, 0, 0, n) -> 0 or -errno: mode 0 allocates every page of [0, n)
  ; and undoes what it added on failure (LXSHMEMC:3561-3573); -EBADF for an fd not
  ; open for writing (LXFSOPENC:283-284). nr 285 (LXSYSTBL64:297).
  (def nb-sys-fallocate-t TIFn
    (ti-fn "nb-sys-fallocate" 2 8
      (t-seq (ti-const 2 0)
      (t-seq (ti-prim 3 (op-lti) 0 2)                     ; fd < 0 ?  (true=tag0)
        (ti-tcase 3 false
          (cons (pair (pair 0 nil) (t-seq (ti-const 4 -9) (ti-ret 4)))
          (cons (pair (pair 1 nil)
            (t-seq (ti-const 5 2147483647)
            (t-seq (ti-prim 6 (op-lti) 5 0)               ; 2147483647 < fd ?  (true=tag0)
              (ti-tcase 6 false
                (cons (pair (pair 0 nil) (t-seq (ti-const 4 -9) (ti-ret 4)))
                (cons (pair (pair 1 nil)
                  (t-seq (ti-sys 7 285 (cons 0 (cons 2 (cons 2 (cons 1 nil)))))   ; mode 0, offset 0, len n
                    (ti-ret 7)))
                nil))
                none))))
          nil))
          none)))))

  ; nb-pool-map(n, fd) -> PoolMapR. pm-r=0 (seals view fd), pm-kind=1 (fd),
  ; pm-unsealed=2 (seals fd), pm-size=3 (size fd), pm-err=4 (errno fd); the Fd
  ; comes back on every arm. The tests run in this order (design question 2): n,
  ; the file system's magic, the seal word, the size, the receiver's own
  ; allocation, the map. A tmpfs f_type with a seal read that succeeds admits a
  ; shmem memfd alone (LXMEMFDC:202-210, :306; LXSHMEMC:2903, :3624). SHRINK and a
  ; write bit are tested as bits. The map is PROT_READ MAP_SHARED, so no store
  ; reaches the creator's bytes, and the view's witness is the pool's [base|size]
  ; cell, so pool-view-read is nb-pool-read itself.
  (def nb-pool-map-t TIFn
    (ti-fn "nb-pool-map" 2 33
      (t-seq (ti-const 2 0)
      (t-seq (ti-prim 3 (op-lei) 0 2)                     ; n <= 0 ?  (true=tag0)
        (ti-tcase 3 false
          (cons (pair (pair 0 nil)
            (t-seq (ti-const 4 22)                        ; EINVAL, no syscall
            (t-seq (ti-cona 5 4 (cons 4 (cons 1 nil)))    ; (pm-err 22 fd)  tag4
              (ti-ret 5))))
          (cons (pair (pair 1 nil)
            (t-seq (ti-call 4 "nb-sys-fstatfs-type" (cons 1 nil))   ; t = f_type | -errno
            (t-seq (ti-prim 5 (op-lti) 4 2)               ; t < 0 ?  (true=tag0)
              (ti-tcase 5 false
                (cons (pair (pair 0 nil)
                  (t-seq (ti-prim 6 (op-sub) 2 4)         ; errno = 0 - t
                  (t-seq (ti-cona 7 4 (cons 6 (cons 1 nil)))   ; (pm-err errno fd)  tag4
                    (ti-ret 7))))
                (cons (pair (pair 1 nil)
                  (t-seq (ti-const 6 16914836)            ; TMPFS_MAGIC 0x01021994
                  (t-seq (ti-prim 7 (op-eqi) 4 6)         ; tmpfs ?  (true=tag0)
                    (ti-tcase 7 false
                      (cons (pair (pair 0 nil)
                        (t-seq (ti-call 8 "nb-sys-get-seals" (cons 1 nil))   ; s = seals | -errno
                        (t-seq (ti-const 9 -22)
                        (t-seq (ti-prim 10 (op-eqi) 8 9)  ; no seal word ?  (true=tag0)
                          (ti-tcase 10 false
                            (cons (pair (pair 0 nil)
                              (t-seq (ti-cona 11 1 (cons 1 nil))   ; (pm-kind fd)  tag1
                                (ti-ret 11)))
                            (cons (pair (pair 1 nil)
                              (t-seq (ti-prim 11 (op-lti) 8 2)     ; s < 0 ?  (true=tag0)
                                (ti-tcase 11 false
                                  (cons (pair (pair 0 nil)
                                    (t-seq (ti-prim 12 (op-sub) 2 8)
                                    (t-seq (ti-cona 13 4 (cons 12 (cons 1 nil)))   ; (pm-err errno fd)  tag4
                                      (ti-ret 13))))
                                  (cons (pair (pair 1 nil)
                                    (t-seq (ti-const 12 2)
                                    (t-seq (ti-prim 13 (op-band) 8 12)    ; s & F_SEAL_SHRINK
                                    (t-seq (ti-const 14 24)
                                    (t-seq (ti-prim 15 (op-band) 8 14)    ; s & (F_SEAL_WRITE|F_SEAL_FUTURE_WRITE)
                                    (t-seq (ti-prim 16 (op-mul) 13 15)    ; 0 exactly when either is clear
                                    (t-seq (ti-prim 17 (op-eqi) 16 2)     ; unsealed ?  (true=tag0)
                                      (ti-tcase 17 false
                                        (cons (pair (pair 0 nil)
                                          (t-seq (ti-cona 18 2 (cons 8 (cons 1 nil)))   ; (pm-unsealed s fd)  tag2
                                            (ti-ret 18)))
                                        (cons (pair (pair 1 nil)
                                          (t-seq (ti-call 18 "nb-sys-fstat-size" (cons 1 nil))   ; z = st_size | -errno
                                          (t-seq (ti-prim 19 (op-lti) 18 2)   ; z < 0 ?  (true=tag0)
                                            (ti-tcase 19 false
                                              (cons (pair (pair 0 nil)
                                                (t-seq (ti-prim 20 (op-sub) 2 18)
                                                (t-seq (ti-cona 21 4 (cons 20 (cons 1 nil)))   ; (pm-err errno fd)  tag4
                                                  (ti-ret 21))))
                                              (cons (pair (pair 1 nil)
                                                (t-seq (ti-prim 20 (op-eqi) 18 0)   ; st_size = n ?  (true=tag0)
                                                  (ti-tcase 20 false
                                                    (cons (pair (pair 0 nil)
                                                      (t-seq (ti-call 21 "nb-sys-fallocate" (cons 1 (cons 0 nil)))   ; a = 0 | -errno
                                                      (t-seq (ti-prim 22 (op-lti) 21 2)   ; a < 0 ?  (true=tag0)
                                                        (ti-tcase 22 false
                                                          (cons (pair (pair 0 nil)
                                                            (t-seq (ti-prim 23 (op-sub) 2 21)
                                                            (t-seq (ti-cona 24 4 (cons 23 (cons 1 nil)))   ; (pm-err errno fd)  tag4
                                                              (ti-ret 24))))
                                                          (cons (pair (pair 1 nil)
                                                            (t-seq (ti-const 23 1)          ; PROT_READ
                                                            (t-seq (ti-const 24 1)          ; MAP_SHARED
                                                            (t-seq (ti-call 25 "nb-sys-mmap" (cons 2 (cons 0 (cons 23 (cons 24 (cons 1 (cons 2 nil)))))))   ; b = base | -errno
                                                            (t-seq (ti-prim 26 (op-lti) 25 2)   ; b < 0 ?  (true=tag0)
                                                              (ti-tcase 26 false
                                                                (cons (pair (pair 0 nil)
                                                                  (t-seq (ti-prim 27 (op-sub) 2 25)
                                                                  (t-seq (ti-cona 28 4 (cons 27 (cons 1 nil)))   ; (pm-err errno fd)  tag4
                                                                    (ti-ret 28))))
                                                                (cons (pair (pair 1 nil)
                                                                  (t-seq (ti-const 27 16)
                                                                  (t-seq (ti-bnew 28 27)            ; the [base|size] witness
                                                                  (t-seq (ti-call 29 "nb-put-u64" (cons 28 (cons 2 (cons 25 nil))))   ; cell[0] := base
                                                                  (t-seq (ti-const 30 8)
                                                                  (t-seq (ti-call 31 "nb-put-u64" (cons 29 (cons 30 (cons 0 nil))))   ; cell[8] := n
                                                                  (t-seq (ti-cona 32 0 (cons 8 (cons 31 (cons 1 nil))))   ; (pm-r s view fd)  tag0
                                                                    (ti-ret 32))))))))
                                                                nil))
                                                                none))))))
                                                          nil))
                                                          none))))
                                                    (cons (pair (pair 1 nil)
                                                      (t-seq (ti-cona 21 3 (cons 18 (cons 1 nil)))   ; (pm-size z fd)  tag3
                                                        (ti-ret 21)))
                                                    nil))
                                                    none)))
                                              nil))
                                              none))))
                                        nil))
                                        none))))))))
                                  nil))
                                  none)))
                            nil))
                            none)))))
                      (cons (pair (pair 1 nil)
                        (t-seq (ti-cona 8 1 (cons 1 nil))   ; (pm-kind fd)  tag1
                          (ti-ret 8)))
                      nil))
                      none))))
                nil))
                none))))
          nil))
          none)))))

  ; nb-pool-unmap(view) -> Unit: munmap(base, size) from the witness, no zeroing.
  ; nb-pool-close's zero loop is a store into the mapping: a fault on a PROT_READ
  ; view and a write over the creator's bytes. Returns the munmap rc (Unit-erased).
  (def nb-pool-unmap-t TIFn
    (ti-fn "nb-pool-unmap" 1 6
      (t-seq (ti-const 1 0)
      (t-seq (ti-call 2 "nb-get-u64" (cons 0 (cons 1 nil)))   ; reg2 = base
      (t-seq (ti-const 3 8)
      (t-seq (ti-call 4 "nb-get-u64" (cons 0 (cons 3 nil)))   ; reg4 = size
      (t-seq (ti-call 5 "nb-sys-munmap" (cons 2 (cons 4 nil)))
        (ti-ret 5))))))))
  ```

  The needles §4's mutants replace each occur once in their def's span:
  `(ti-const 4 11)`, `(ti-call 9 "nb-sys-fallocate" (cons 5 (cons 0 nil)))` in
  `nb-pool-make-t`; `(ti-fn "nb-pool-create" 1 3`, `(ti-const 1 23)`, `(ti-ret
  2)` in `nb-pool-create-t`; `(ti-const 1 3)` in `nb-pool-rw-create-t`;
  `(ti-prim 3 (op-lei) 0 2)`, `(ti-cona 8 1 (cons 1 nil))`, `(ti-const 9 -22)`,
  `(ti-const 12 2)`, `(ti-prim 13 (op-band) 8 12)`, `(ti-prim 15 (op-band) 8
  14)`, `(ti-prim 16 (op-mul) 13 15)`, `(ti-prim 20 (op-eqi) 18 0)`, `(ti-call
  21 "nb-sys-fallocate" (cons 1 (cons 0 nil)))`, `(ti-prim 22 (op-lti) 21 2)`,
  `(ti-const 23 1)` in `nb-pool-map-t`.
- **Change, `sys-lib`:** after `(cons nb-pool-close-t`, eight lines `(cons
  nb-pool-make-t`, `(cons nb-pool-rw-create-t`, `(cons nb-pool-map-t`, `(cons
  nb-pool-unmap-t`, `(cons nb-sys-get-seals-t`, `(cons nb-sys-add-seals-t`,
  `(cons nb-sys-fstat-size-t`, `(cons nb-sys-fallocate-t`; the closing run
  gains eight `)`. `(cons nb-pool-create-t` stays where it is.
- **Change, the manifest:** after the `nb-sys-fstatfs-type` row,

  ```
      (cons (sys-row "nb-sys-get-seals"     72)   ; E349: fcntl F_GET_SEALS, the receiver reads a pool's seals (LXSYSTBL64:84)
      (cons (sys-row "nb-sys-add-seals"     72)   ; E349: fcntl F_ADD_SEALS, the creator seals its kind
      (cons (sys-row "nb-sys-fstat-size"     5)   ; E349: fstat, st_size at byte 48 (LXSYSTBL64:17)
      (cons (sys-row "nb-sys-fallocate"    285)   ; E349: fallocate mode 0 over [0, n) (LXSYSTBL64:297)
  ```

  the closing run gaining four `)`.
- **Change, the table:** after the `"pool-close"` row,

  ```
    (cons (pair "pool-rw-create" "nb-pool-rw-create") ; E349  the window kind, sealed SEAL|SHRINK
    (cons (pair "pool-rw-write"  "nb-pool-write")     ; E349  ─┐
    (cons (pair "pool-rw-read"   "nb-pool-read")      ; E349   │ PoolRw on the Pool bodies, one witness
    (cons (pair "pool-rw-close"  "nb-pool-close")     ; E349  ─┘
    (cons (pair "pool-map"       "nb-pool-map")       ; E349  kind, seals, size, allocation, PROT_READ map
    (cons (pair "pool-view-read" "nb-pool-read")      ; E349  the view's read is pool-read's body
    (cons (pair "pool-view-close" "nb-pool-unmap")    ; E349  unmap, no zeroing
  ```

  the closing run gaining seven `)`, and the `"pool-create"` row's comment
  becomes `; E122, E349  size -> PoolR: memfd/ftruncate/fallocate/mmap, sealed 23`.
  Under rule 6's `E262` branch these are leaf rows instead.
- **Change, `syscall-map.py`:** the line `"pool-create": ["memfd_create",
  "ftruncate", "mmap"],` becomes `"pool-create": ["memfd_create", "ftruncate",
  "fallocate", "mmap", "fcntl"],` and a new line after it reads
  `"pool-rw-create": ["memfd_create", "ftruncate", "fallocate", "mmap", "fcntl"],
  "pool-rw-write": [], "pool-rw-close": ["munmap", "close"], "pool-map":
  ["fstatfs", "fcntl", "fstat", "fallocate", "mmap"], "pool-view-read": [],
  "pool-view-close": ["munmap"],` (wrapped at the file's width);
  `docs/definitions/syscall-map.md` regenerated with `--md` from HEAD.
- **Change, the window path** (question 24, `:628-633`), each site re-found by
  step 0's grep:

  | file | type sites to `PoolRw` / `PoolRwR` | crossings to the `pool-rw-` family | other |
  |---|---|---|---|
  | `prog/demo/wl-client.chiral` | `:18`, `:20`, `:35`, `:37`, `:160` | `:30`, `:50`, `:58`, `:64`, `:200`, `:205`, `:213` | the pattern `(pool-r pl fd)` at `:201` to `(pool-rw-r pl fd)` |
  | `prog/demo/tomodachi.chiral` | `:19`, `:27`, `:29`, `:47`, `:98` | `:22`, `:78`, `:90`, `:102`, `:107`, `:119` | |
  | `prog/demo/node-render.chiral` | `:13`, `:20`, `:22`, `:36` | `:16`, `:52`, `:64` | |
  | `prog/demo/sprites.chiral` | `:66` (two), `:75` (two) | `:71` | |
  | `prog/demo/profile-tomodachi.chiral` | `:22` (two) | the port list `:32`, three names | the comments `:24`, `:37` restated |
  | `prog/demo/profile-node-render.chiral` | `:10` (two) | the port list `:15`, three names | |

  22 type sites, 23 crossing names, one pattern. `(memory linear)` stays.
- **Change, `E277`** (`prog/gate-dep-seat.chiral`, `tools/test/dep-seat.sh`,
  `tools/test/samples/e277/c13.chiral`, `c14.chiral`): `c13.chiral` is
  `c11.chiral` with `pool-rw-create` at the seat; `c14.chiral` is `c11.chiral`
  with `(pool-map (rd t) (adopt-fd 0))` at the seat; rows C13 and C14 after C12
  (`:259`), `"pool-rw-create's w n seat"` and `"pool-map's w n seat"`; the seat
  map gains `((str-eq s "pool-rw-create.n") "C13")` and `((str-eq s
  "pool-map.n") "C14")` (`:452-453`); `gds-twelve` (`:471`) renamed
  `gds-seats` at every use and reading `buf-new.n=C01 buf-grow.m=C02
  buf-from-arr.n=C03 hbuf-new.n=C04 hbuf-grow.m=C05 hbuf-from-arr.n=C06
  bbuf-new.n=C07 bbuf-grow.m=C08 bbuf-fill-from.n=C09 bbuf-from-bytes.n=C10
  pool-create.n=C11 pool-rw-create.n=C13 pool-map.n=C14 grid-new.n=C12 `;
  `gds-every-c` (`:526`) gains `C13 C14`; the header's C range (`:37`), census
  count (`:47`), C0a's and C0b's counts (`:51`, `:53`) and MK1's row (`:57`); the
  census-seat comment (`:67-70`) names both; C0's row text (`:507`) reads
  "fourteen"; C0a's and C0b's pinned outputs `"15 true"` and `"13 false"`, and
  their row texts "fifteen" and "thirteen" (`:513-519`); `dep-seat.sh:62` gains
  `C13:c13 C14:c14`.
- **Change, the re-pins:** Phase 58's `tools/test/samples/e39/corpus.tsv`
  re-recorded (`effect-row.sh --record`), names and observations identical, the
  hashes moved; Phase 61's `Q` (`prog/gate-region-buffer.chiral:331`, the sha256
  of `q_no_buffer`'s ELF) re-pinned from the candidate, with a ⚑ note above
  `E338`'s at `:556` naming the bytes and hash before and after.
- **Change, rule 6's branches** where step 0 found the unit landed.
- **Build rule:** `sys.chiral`, the manifest, the table and both port files are
  in `prog/compiler.prog`'s closure, so `build-new → test → promote` per
  `docs/definitions/working-discipline.md`: generations from one blob until two
  consecutive are byte-identical, each under `ulimit -s unlimited` and through
  `tools/contain/contain.sh` at its 3072 MB default (C1 peaked at 683 MB here), a
  non-empty check before each `cmp`, a stop at `C4`. The edit adds routines the
  emitter links into every image, so the first agreement is `C2 == C3`.
- **Base reading, before `C1`:** with this step's `pool.port` in the working
  tree, `ok.chiral` built by the shipped binary refuses (`extern does not lower:
  pool-map`, or the first unrouted name; record it): the face loads and no new
  key routes yet.
- **Land checks, same commit:** OK, KIND-POOL and KIND-RW run by hand under the
  front end's protocol on `C(n)`, SIZE, UNSEALED, NOWRITE and the three KIND
  rows by hand: each its expected value (§4). The six window files `check OK` on
  `C(n)`. NX1 and NX2 by hand where the host's level admits them. Phase 4
  (`profile-target.sh`), Phase 5 (`syscall-manifest.sh`), Phase 37
  (`extern-honesty.sh`), Phase 58, Phase 61 and Phase 74 (`dep-seat.sh`) green.
- **Then, Phase 25's pin, its own commit:** `E185_BASE_REV`'s default
  (`tools/test/apply-word.sh:147`) moves to step 2's commit, and a ⚑ line
  appended after the last one at the file's end (`:384`; the lines above are
  cited by number) names E349 the tenth such change, as `f61a5387` did after `E338`;
  Phase 25 green. It cannot ride in step 2's commit, which it names. Rule 4
  holds the window between the two.
- **Size:** M, about 380 lines of `lib/` added (40 `pool.port`, about 330
  `sys.chiral` with 55 removed, 4 manifest, 7 table), 2 of `tools/`, about 45 of `prog/demo/`, about 34 of
  `E277`, the regenerated doc, two re-pins and the fixpoint.

### Step 3: the gate, Phase 148 (a later commit)
- **Target:** `prog/gate-pool-map.chiral` (the judge, entry
  `gate-pool-map-main`), `tools/test/pool-map.sh` (the front end), one
  `run_phase 148 "pool-map maps a sealed pool read-only; the pool's kind is its porttype (E349)" pool-map.sh`
  line in `tools/test/run-tests.sh`.
- **The staged compiler SW:** a scratch `lib/` with four `edit_def` calls on
  `lib/lowering/tal/sys.chiral`, each refused unless its needle occurs once in
  the def's span and one line changed: in `nb-pool-create-t`, `(ti-fn
  "nb-pool-create" 1 3` to `(ti-fn "nb-pool-create" 1 4`; `(ti-const 1 23)` to
  `(ti-const 3 4096) (t-seq (ti-prim 1 (op-sub) 0 3)`; `(ti-ret 2)` to `(ti-ret
  2))`; in `nb-pool-make-t`, `(ti-call 9 "nb-sys-fallocate" (cons 5 (cons 0
  nil)))` to `(ti-const 9 0)`. A pool of size `n` is then sealed `n - 4096`
  with no creator allocation. SW is the staged rows' peer, so it is not counted
  among the mutants; a wrong stage reads red.
- **Change:** the front end copies `open-ro.sh`'s shape (`tools/test/open-ro.sh:33-148`)
  and `edit_def`, and a `swap_line FILE NEEDLE REPL` on `drop_line`'s refusals
  (`:82-92`; the needle once in the file, one line changed, the count kept):
  resolve each fixture under `lib:prog`; build SW; build the rows' ELFs with `$CC`
  (SW for SPARSE and `staged.chiral`); check `/dev/shm` reads `1021994` from
  `stat -f -c %t` and both `/dev/shm/chirality-e349-*` names are absent, then
  `mkfifo` the FIFO (precondition P, else UNSEALED and KIND-FIFO are a named
  precondition failure), the two names removed by the `EXIT` trap as well as at
  the end; read `/dev`'s magic into a `devmagic` line; read
  `/proc/sys/vm/memfd_noexec` into a `nxlevel` line, and check precondition U,
  that `unshare` is found and `unshare -pf --mount-proc /bin/sh -c 'echo L
  >/proc/sys/vm/memfd_noexec'` succeeds for each level L above the host's,
  handing the path as an `unshare` line (else NX1 and NX2 are a named
  precondition failure); read precondition H, the shmem huge-page policy of §2,
  into an `hpolicy` line (else the `st_blocks` reads are a named precondition
  failure); read the two later-landing states into `e267 yes|no` (whether
  `lib/lowering/upper/lower.chiral` defines `thr-rows`) and `e262 yes|no`
  (whether `lib/lowering/tal/known-externs.chiral` exists). It runs the
  four front-end rows itself: the fixture's stdin a FIFO the front end holds,
  stdout a file; it waits, under a 10 s deadline, for the fixture's line or its
  exit; at OK's and SPARSE's two blocks it reads `stat -L -c %b
  /proc/<pid>/fd/<slot>`; at KIND-POOL's block it writes one byte `Z` through
  `dd of=/proc/<pid>/fd/<slot> bs=1 seek=20 count=1 conv=notrunc` and runs
  `truncate -s 8192` on the path; at KIND-RW's block it reads `st_blocks`, runs
  `truncate -s 8192` then `truncate -s 2048`, then the `dd`; it releases each
  block with one byte, closes the FIFO and reads the exit status, or the signal
  as `128 + sig`. Each run hands the judge one `obs` line (§4's forms); a
  fixture that exits before its line hands its status and `-` for each read. For
  each mutant it applies the edit over a fresh copy of `lib/` (or SW's `lib/`),
  builds the compiler from `prog/compiler.prog`, checks the scratch source
  differs from its base and the compiler from `$CC` (non-empty, then `cmp`),
  rebuilds the rows §4 names for it, runs the front-end rows, and hands one `mut`
  line per mutant with each rebuilt row's ELF path or `obs` line. MT1 and MT2
  run only on `e267 yes`; MR10, MW4 and MW5 swap their wrapper name in
  `crossing-wraps.chiral` on `e262 no` and in `known-externs.chiral` on `e262
  yes`. ML1 to ML7 swap one line of a scratch `lib/ports/pool.port` and
  recompile the type rows with `$CC`. Then it removes the two `/dev/shm` names, hands the judge its lines
  on stdin, and runs it last.
- **The judge** runs each judge-row ELF through `gj-run` under its deadline (KIND-PIPE
  through `gj-run-argv` as `/bin/sh -c 'true | exec "$0"' <elf>`; NX1 and NX2
  as `<unshare> -pf --mount-proc /bin/sh -c 'echo L >/proc/sys/vm/memfd_noexec
  && exec "$0"' <elf>` at L 1 and 2, each only where L is above `nxlevel`) and reads
  `gj-ran` with the row's exit and stdout; compiles each type row's blob with
  `$CC` as `prog/gate-dep-seat.chiral:129-131` does and reads the refusal's
  stderr; compares each `obs` line; and for each `mut` line computes the red set
  over the rows it names and compares it with the pinned set. A `gj-signaled`
  outcome is red and names its signal; a `gj-timed-out` outcome is red. The
  header lists rows, the stage and mutants as `prog/gate-open-ro.chiral:1-41`
  does. The judge declares no `extern` and no `porttype`
  (`records/author-calls.md:698`).
- `tools/test/run-tests.sh` carries another lane's uncommitted hunks today.
  The `run_phase` line lands on HEAD's copy (a worktree, or `git apply --cached`
  of the one hunk), never by sweeping theirs.
- **Size:** M, about 440 lines of judge, 290 of front end, 1 suite line.

### Step 4: the outside names (its own commit, in either order against `E342`)
- **Target:** `tools/test/census/name-outside.chiral`, `name-outside-entries`
  (`E342`'s Step 3, `docs/elements/specs/E342-shrednet-name-check-every-name-SPEC.md:162-166`).
- **Change:** append §5's 29 entries at the end of the list, each row
  `shrednet/SN4`, so no other row's entry moves. Phase 139 then reads its live
  row with these as subjects and no finding (§2 measured them exact-free; the
  two `seals` names meet the component word and carry `kernel-seal`); L3 reads
  each entry's name, row and mark non-empty or `""`, and no name twice.
- **Order** (`E350` SPEC Step 5's form): the step needs step 2's sites at HEAD
  and `E342`'s file tracked at HEAD.
  - `E342` landed first: this step lands after step 2, Phase 139 run once.
  - E349 landed first: steps 0 to 3 land and this step stays open here. It
    lands as its own commit once `E342` is committed, Phase 139 run once.
    `E342`'s build seeds `E339`'s twelve and none of these, so neither SPEC is
    edited for the order.
  - It never runs while `E342`'s build, or another unit's append to the same
    file, is live (`docs/decisions/decision-dispatch-cadence.md:51`, one writer
    per file).
- **Size:** S, 29 lines.

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same
> blob until two consecutive agree, a non-empty check before every `cmp`, a stop
> at `C4`. A comment-only edit counts. Step 1's fixtures, step 2's window files
> and `E277` files, and step 3's judge are outside `prog/compiler.prog`'s closure
> and move no promoted binary.

## 4. Conformance gate

- **Baseline:** no root calls `pool-map`, `pool-rw-create` or a view crossing;
  each is undeclared and the shipped compiler refuses any root naming it (step 0
  records the text). No phase observes a pool's seals, its allocation, a second
  view of one file, or a pool's kind.
- **Expected:** every row holds.

| row | fixture, compiler, runner | observes | expected |
|---|---|---|---|
| OK | `ok`, `$CC`, front end | create, `F_GETFD`, block, write, map, block, view reads, a later write seen, close | `obs OK 42 8 8` |
| SPARSE | `sparse`, SW, front end | a creator with no allocation, sealed 23, at 4119 | `obs SPARSE 42 0 16`: the receiver's own allocation observed |
| S17 | `staged`, SW, judge | sealed 17, no `SHRINK` | line 1 `unsealed 49` |
| S7 | `staged`, SW, judge | sealed 7, no write bit (T6) | line 2 `unsealed 39` |
| S18 | `staged`, SW, judge | sealed 18, `SHRINK` and `FUTURE_WRITE` alone | line 3 `r 50 read-ok` |
| SRW | `staged`, SW, judge | a `PoolRw` pool at the receiver | line 4 `unsealed 35` |
| SIZE | `size`, `$CC`, judge | `n` 8192, 2048, 0 on a 4096 pool | `size 4096`, `size 4096`, `err 22` |
| KIND-PIPE | `kind-pipe`, `$CC`, judge through `/bin/sh` | a pipe | `kind`, by `f_type` |
| KIND-NULL | `kind-null`, `$CC`, judge | `/dev/null` | `kind`; by the seal read where `devmagic` is `1021994`, by `f_type` otherwise |
| KIND-FIFO | `kind-fifo`, `$CC`, judge, P | a FIFO on tmpfs | `kind`, by the seal read |
| UNSEALED | `unsealed`, `$CC`, judge, P | a regular tmpfs file | `unsealed 1` |
| NOWRITE | `nowrite`, `$CC`, judge | the pool's file reopened `O_RDONLY` (T4) | `err 9` |
| FORGED | `forged`, `$CC`, judge | an `Fd` past `2^31` whose low 32 bits name a sealed pool | `err 9`, from the seal read's bound |
| KIND-POOL | `kind-pool`, `$CC`, front end | a peer's write and grow through the path | `obs KIND-POOL 42 write=fail grow=fail` |
| KIND-RW | `kind-rw`, `$CC`, front end | the same, a shrink, the byte read back, then `pool-map` | `obs KIND-RW 42 blocks=8 grow=ok shrink=fail write=ok` |
| NX1, NX2 | `nx`, `$CC`, judge through `unshare`, U | both creators and the receiver in a child pid namespace at `vm.memfd_noexec` 1 and 2 | `r 55` then `unsealed 35`, each; a level at or below `nxlevel` reads `n/a`, pinned so, since OK and KIND-RW run at the host's own level |
| VIEW-WRITE, VIEW-CLOSE | type rows, `$CC` | a store crossing on a view | `load: type mismatch` each |
| KIND-T1 to KIND-T4 | type rows, `$CC` | each kind at the other's seat, each write crossing on the other kind | `load: type mismatch` each |
| KIND-T5 | type row, `$CC` | a `PoolRw` at an omega parameter | `load: function parameter of a linear type at quantity omega -- a linear parameter must be declared (1 x T)` |
| M0 | | each mutant handed in once, its source differing from its base and its compiler from `$CC` | 24 compiler `mut` lines, 26 where `E267` has landed, and seven lib-only |

- **Rebuild sets.** R: OK, SIZE, KIND-PIPE, KIND-NULL, KIND-FIFO, UNSEALED,
  NOWRITE, FORGED, KIND-RW, over `lib/`. FORGED stays green under every R
  mutant but MB: it leaves at the seal read's bound, before any edited test. W: S17, S7, S18, SRW, SPARSE, over SW's `lib/`.
  C: OK, KIND-POOL, KIND-RW, over `lib/`. T: the seven type rows, `$CC` over a
  scratch `pool.port`. A pinned red set names the rows that turn red among the
  rows its mutant rebuilds; every other rebuilt row stays green. KIND-NULL joins
  MR6's set where `devmagic` is `1021994` and MR11's otherwise. NX1 and NX2 run
  on `$CC` alone and join no rebuild set.

| mutant | edit, in a scratch copy (def: needle → replacement) | rebuilds | pinned red set |
|---|---|---|---|
| MR1 | over SW, `nb-pool-map-t`: `(ti-prim 13 (op-band) 8 12)` → `(ti-prim 13 (op-add) 12 2)`, `SHRINK` never read | W | [S17]: `r 49 read-ok` |
| MR2 | over SW, `nb-pool-map-t`: `(ti-prim 15 (op-band) 8 14)` → `(ti-prim 15 (op-add) 14 2)`, the write bits never read | W | [S7 SRW]: `r 39 read-ok`, `r 35 read-ok`, the misrouted kind mapped |
| MR3 | `nb-pool-map-t`: `(ti-prim 16 (op-mul) 13 15)` → `(ti-prim 16 (op-div) 15 14)`, both write bits demanded | R | [OK SIZE NOWRITE]: 55 reads `pm-unsealed`, OK code 22 |
| MR4 | over SW, `nb-pool-map-t`: `(ti-const 12 2)` → `(ti-const 12 4)`, `GROW` demanded in `SHRINK`'s place | W | [S18]: `unsealed 50` |
| MR5 | `nb-pool-map-t`: `(ti-prim 20 (op-eqi) 18 0)` → `(ti-prim 20 (op-lei) 0 18)`, `st_size >= n` | R | [SIZE]: line 2 `r 55` |
| MR6 | `nb-pool-map-t`: `(ti-const 9 -22)` → `(ti-const 9 -1000000)`, the seal read's `EINVAL` to `pm-err` | R | [KIND-FIFO], and KIND-NULL by `devmagic`: `err 22` |
| MR7 | `nb-pool-map-t`: `(ti-prim 22 (op-lti) 21 2)` → `(ti-prim 22 (op-lti) 21 21)`, the allocation's error ignored | R | [NOWRITE]: `r 55` |
| MR8 | over SW, `nb-pool-map-t`: `(ti-call 21 "nb-sys-fallocate" (cons 1 (cons 0 nil)))` → `(ti-const 21 0)`, the receiver's allocation dropped | W | [SPARSE]: `obs SPARSE 42 0 8` |
| MR9 | `nb-pool-map-t`: `(ti-const 23 1)` → `(ti-const 23 3)`, the view mapped `PROT_READ\|PROT_WRITE` | R | [OK]: `pm-err 1`, code 24 (T3) |
| MR10 | `crossing-wraps`: `"nb-pool-unmap"` → `"nb-pool-close"`, the view's close zeroes | R | [OK]: signal 11 at `pool-view-close`, `obs OK 139 8 8` |
| MR11 | `nb-pool-map-t`: `(ti-cona 8 1 (cons 1 nil))` → `(ti-cona 8 4 (cons 6 (cons 1 nil)))`, the `f_type` refusal answered as `pm-err` | R | [KIND-PIPE], and KIND-NULL by `devmagic`: `err 16914836` |
| MR12 | `nb-pool-map-t`: MR1's and MR2's edits together, the seal test dropped whole | R | [UNSEALED KIND-RW]: `size 0`; KIND-RW code 46 |
| MR13 | `nb-pool-map-t`: `(ti-prim 3 (op-lei) 0 2)` → `(ti-prim 3 (op-lti) 0 2)`, `n = 0` admitted | R | [SIZE]: line 3 `size 4096` |
| MB | three edits: `nb-sys-get-seals-t` and `nb-sys-fstat-size-t`, `(ti-prim 5 (op-lti) 4 0)` → `(ti-prim 5 (op-lti) 1 1)`; `nb-sys-fallocate-t`, `(ti-prim 6 (op-lti) 5 0)` → `(ti-prim 6 (op-lti) 2 2)`; the receiver's upper bounds dropped | R | [FORGED]: `r 55` |
| MC1 | `nb-pool-make-t`: `(ti-const 4 11)` → `(ti-const 4 3)`, `MFD_NOEXEC_SEAL` dropped | C | `nxlevel` 0: [OK KIND-RW]: OK code 12 (seals 23); KIND-RW code 48 (`pm-unsealed 3`). `nxlevel` 1 or 2: [], by impossibility, the kernel adding `MFD_NOEXEC_SEAL` itself (`LXMEMFDC:341-342`; §2) |
| MC2 | `nb-pool-make-t`: `(ti-const 4 11)` → `(ti-const 4 10)`, `MFD_CLOEXEC` dropped | C | [OK]: code 11 |
| MC3 | `nb-pool-create-t`: `(ti-const 1 23)` → `(ti-const 1 7)`, no write bit | C | [OK KIND-POOL]: OK code 22; KIND-POOL `write=ok grow=fail`, code 32 |
| MC4 | `nb-pool-make-t`: `(ti-call 9 "nb-sys-fallocate" (cons 5 (cons 0 nil)))` → `(ti-call 9 "nb-sys-add-seals" (cons 5 (cons 1 nil)))`, sealed before the map | C | [OK KIND-POOL KIND-RW]: each exits 255 before its line (T7; the second `F_ADD_SEALS` on a `SEAL`ed `PoolRw` fails `EPERM`) |
| MC5 | `nb-pool-make-t`: `(ti-call 9 "nb-sys-fallocate" (cons 5 (cons 0 nil)))` → `(ti-const 9 0)`, the creator's allocation dropped | C | [OK KIND-RW]: OK's first read 0; KIND-RW `blocks=0` |
| MW1 | `nb-pool-rw-create-t`: `(ti-const 1 3)` → `(ti-const 1 23)` | C | [KIND-RW]: `grow=fail write=fail`, code 41 (byte 20 never written) |
| MW2 | `nb-pool-rw-create-t`: `(ti-const 1 3)` → `(ti-const 1 7)`, `GROW` set | C | [KIND-RW]: `grow=fail`, code 48 (`pm-unsealed 39`) |
| MW3 | `nb-pool-rw-create-t`: `(ti-const 1 3)` → `(ti-const 1 2)`, `SEAL` dropped | C | [KIND-RW]: code 48 (`pm-unsealed 34`) |
| MW4 | `crossing-wraps`: `"nb-pool-create"` → `"nb-pool-rw-create"`, `pool-create` routed to the window kind | C | [OK KIND-POOL]: OK code 22 (`pm-unsealed 35`); KIND-POOL `write=ok grow=ok`, code 32 |
| MW5 | `crossing-wraps`: `"nb-pool-rw-create"` → `"nb-pool-create"` | C | [KIND-RW]: `grow=fail write=fail`, code 41 |
| MT1 | on `e267 yes`: `lib/lowering/upper/lower.chiral`, `swap_line` `(thr-row "pool-view-read"` → `(thr-row "pool-view-rexd"`, the row keyed off its crossing (a dropped line would unbalance the list's closing run, `E338`'s M1) | R | [OK]: any reading other than `obs OK 42 8 8` |
| MT2 | on `e267 yes`: `swap_line` `(thr-row "pool-rw-read"` → `(thr-row "pool-rw-rexd"` | C | [KIND-RW]: any reading other than green |
| ML1 | `pool.port`, `swap_line`: `(1 p (Pool n)) Unit)` → `(1 p (PoolView n)) Unit)`, `pool-close` taking a view | T | [VIEW-CLOSE]: compiles (D9) |
| ML2 | `(1 p (Pool n)) I64 Bytes` → `(1 p (PoolView n)) I64 Bytes`, `pool-write` taking a view | T | [VIEW-WRITE]: compiles |
| ML3 | `(1 p (Pool n)) I64 Bytes` → `(1 p (PoolRw n)) I64 Bytes` | T | [KIND-T3] |
| ML4 | `(1 p (PoolRw n)) I64 Bytes` → `(1 p (Pool n)) I64 Bytes` | T | [KIND-T4] |
| ML5 | `PoolRwR`'s field `(1 pool (PoolRw n))` → `(1 pool (Pool n))` | T | [KIND-T1]: the refusal text changes (measured on `efb42830`, `extern does not lower`; compiles on a compiler carrying step 2) |
| ML6 | `PoolR`'s field `(1 pool (Pool n))` → `(1 pool (PoolRw n))` | T | [KIND-T2], as ML5 |
| ML7 | `(porttype PoolRw (n I64))` → `(data PoolRw ((n I64)) (pool-rw-unlinear))` | T | [KIND-T5]: compiles (D9) |

- **No mutant, by impossibility** (`records/author-calls.md:549` admits
  impossibility alone): an `MFD_ALLOW_SEALING`-dropped creator (flags 9) is the
  same file as flags 11, since `MFD_NOEXEC_SEAL` alone clears `F_SEAL_SEAL`
  (`LXMEMFDC:476-477`), so no row can tell them apart; the `f_type` test's
  refusal of a shmem-backed file system other than tmpfs (hugetlbfs) is
  unreachable, since no extern makes a hugetlb memfd, and every other kind the
  gate stages also fails the seal read (design, "Parts no row reaches"); MR11
  shows the arm is reached, not that the test is needed.
- **Every arm is reached:** `pm-r` (OK, SPARSE, S18), `pm-kind` by `f_type`
  (KIND-PIPE) and by the seal read (KIND-FIFO), `pm-unsealed` (S17, S7, SRW,
  UNSEALED, KIND-RW), `pm-size` (SIZE), `pm-err` from `n` (SIZE) and from the
  allocation (NOWRITE), from the seal read (FORGED). The `fstatfs`, `fstat` and
  `mmap` error arms are not staged: a valid `Fd` meets none of them, and a forged
  one meets the seal read's bound first. A tag written wrong in a `ti-cona` reads as another arm in the
  row that reaches it (question 13's deferral to `E300` holds).
- **Census rule:** the gate holds no count;
  `docs/decisions/decision-census-gates.md` does not reach it. `E277`'s census is
  that phase's, moved in step 2.
- **Named phase:** Phase 148, `pool-map.sh`. 25 compiler builds (SW and 24
  mutants; 27 where `E267` has landed), about 10 s and 683 MB each measured, run
  serially; standalone through `tools/contain/contain.sh -- bash
  tools/test/pool-map.sh`.
- **Stated bound:** the gate shows the two creators' seal sets, allocation,
  close-on-exec and order, at the host's `vm.memfd_noexec` level and at each
  level above it (NX1, NX2), the receiver's conjunction in its order, its
  allocation of a sparse pool, a forged descriptor stopped at the fd bound, the
  view's reads of the creator's later bytes, a close that leaves the pool
  intact, a peer's write and grow refused on `Pool` and admitted on `PoolRw`,
  the misroute refused at the receiver, and each kind and the view refused at a
  foreign seat. One process holds the creator and the receiver, which is what a
  receiver holds (S17); two processes meet in `E357`'s bus pair (rows B1 to B5). `st_blocks` is the
  gate's observer of allocation and never the receiver's check, and it reads
  base pages only under precondition H.
- **What no peer can do to the receiver, and what the gate cannot stage.** Once
  `pm-r` returns, the receiver touches only `[0, n)` of a file whose every page
  its own `fallocate` made present; a page leaves the file only by a shrink,
  which `SHRINK` refuses, or a punch, which either write bit refuses
  (`LXSHMEMC:1263-1264`, `:3485`), and a later fault finds the folio and
  allocates nothing (`LXSHMEMC:2379-2383`, `:2399`). That holds at every
  `vm.overcommit_memory` value: at 0 and 1 the allocation succeeds or answers
  an errno, at 2 it answers `pm-err 28` where pages are short, and no value
  reaches a page already present. It holds at every `vm.memfd_noexec` value: the
  receiver tests bits, and both creators' word carries `MFD_NOEXEC_SEAL` (NX1,
  NX2). Unstaged: `vm.overcommit_memory` is one value for the machine, so no row
  runs at 2, observes the `SIGBUS` a hole raises there, or reaches `pm-err 28`,
  which crosses NOWRITE's arm; levels of `vm.memfd_noexec` below the host's,
  since a child namespace only raises it; a `PoolRw` pool's punch by its peer
  under strict overcommit, which can end the creator, a limit forced by the
  compositor's read-write map (design, the position table); no compositor maps a
  `PoolRw` here, the write through the path meeting the same seal mask (T10),
  and a window on a real compositor is `native-window`'s. Named limits that are
  not the map's: the receiver's allocation of a sparse foreign pool charges up
  to `n`, its own argument, to its memory cgroup, whose limit answers by reclaim
  or its OOM killer (design question 16); `pool-view-read` exits on an
  out-of-range offset, so a program that reads at a peer-written offset can end
  itself (question 12, `memory-discipline/M15`); a swap read error or the
  global OOM killer (the design's residue).
- **Done when:** this SPEC passes SPEC audit, step 2 lands at a named fixpoint
  with its land checks green, and step 3 lands Phase 148 with every row green and
  each mutant run on its pinned red set.

## 5. Residue and links

- **Design residue:** the design costed the map body at about 100 lines and the
  staged creators as edits to `nb-pool-make-t` alone; this SPEC writes six
  inline `pm-err` arms (about 120 lines) and stages through one compiler whose
  word lives in the wrapper (§2). The design's KIND-T5 form and its whole-word
  mutant are replaced by the forms §2 measured. Question 14 gives `pm-unsealed`
  the `kernel-seal` mark; `E342`'s rule splits it to `pm` and `unsealed`, which
  meet no component word (`E342` SPEC `:312-313`), so it takes `""` here. The
  design's `vm.memfd_noexec` bullet (`:114-115`) and T9 say a word without
  `MFD_NOEXEC_SEAL` is refused at level 2; the pinned source adds the flag at
  every level from 1 (`LXMEMFDC:341-342`) and refuses only `MFD_EXEC` there,
  measured (§2). Each is owed to the design's next revisit; none changes the
  shape. FD-209's sentence on level 2 (`records/findings.md:6153`) is owed the
  same correction, the orchestrator's.
- **Deliberately unbuilt:**
  - a resize of `PoolRw` and the allocation of a grown region: `native-window/W3`.
  - a lent typestate per porttype: `concurrency/CC4`.
  - the creator's close zeroing what readers see: `shrednet/SN7` (question 11).
  - a refined offset surface over `pool-view-read` and `pool-rw-read`:
    `memory-discipline/M15`.
  - tags written as literals in the new `ti-cona` bodies: `E300`
    (`lowering-and-emit/LE41`), PRB-190.
  - `nb-sys-fstatfs-type`'s unbounded fd: named in the design's position table;
    no row owns it.
  - a fallback word for kernels before 6.3: none, question 17.
- **Revisits owed where E349 lands first** (rule 6). Each is one `revisit` run on
  one SPEC, trigger E349's landing commit, and each SPEC's step 0 still re-counts
  on its own HEAD; the counts below are deltas over whatever that step reads.
  - **`E298`** (`docs/elements/specs/E298-cell-kernel-writes-region-buffer-SPEC.md`):
    (1) step 2's written-seat bullet (`:388-391`): the position table gains
    `fallocate` 285 with no pointer position, one number more than the floor
    issued before; 5, 72 and 138 are there already. (2) The admitted bullet
    (`:393-402`): "for the keys `pool-write` and `pool-close` alone, the `Pool`'s
    own mapping (`ti-bput`, and `munmap` 11 argument 0)" becomes those four keys
    with `pool-rw-write` and `pool-rw-close`, and the key `pool-view-close` is
    admitted for `munmap` 11 argument 0 alone. MX6's `pool-write2` (`:517`)
    still names no admitted key and stays. (3) The raw-address bullet
    (`:418-422`): `pool-rw-create` and `pool-map` reach `nb-sys-mmap` with the
    address a `ti-const 0`, as `pool-create` does. (4) Row R's want (`:479`): `k`
    seven higher. (5) §2's reach-rule row (`:111`) names the mapping keys with
    the two `pool-rw-` keys beside `pool-write` and `pool-close`. No `E298` row
    calls a pool crossing, so no other row or mutant moves.
  - **`E267`** (`docs/elements/specs/E267-pool-read-returns-bytes-alone-SPEC.md`):
    (1) step 1's `thr-rows` (`:231-234`): three rows, `pool-read`'s and
    `(thr-row "pool-view-read" "PoolViewReadR" "pvr-r" (tt-bytes) 1 0)`,
    `(thr-row "pool-rw-read" "PoolRwReadR" "prwr-r" (tt-bytes) 1 0)`, each `pr-r`'s
    layout with field 1 the crossing's argument 0, and the table's comment saying
    every key routed to `nb-pool-read` owns a row. (2) K1 (`:366-367`): exactly
    three `row` lines, each pinned. (3) M-ARG (`:409`): its needle `(tt-bytes) 1
    0)` then occurs three times and the edit is refused; the needle becomes
    `"pool-read" "PoolReadR" "pr-r" (tt-bytes) 1 0)`, its red set unchanged,
    since E267's subjects read through `pool-read` alone. (4) L1 to L4, T1, W1
    and R1 to R11 stay: no subject calls a view or a `PoolRw`. Phase 148's MT1
    and MT2 then run by themselves (§2, the later-landing row).
  - **`E262`** (`docs/elements/specs/E262-one-table-every-compiler-known-SPEC.md`):
    (1) step 1's B0 (`:151-157`): seven more `kx-typed` rows at `kf-cross`, after
    `pool-close`'s in `crossing-wraps`' order, `pool-rw-create`, `pool-rw-write`,
    `pool-rw-read`, `pool-rw-close`, `pool-map`, `pool-view-read`,
    `pool-view-close` with wraps `nb-pool-rw-create`, `nb-pool-write`,
    `nb-pool-read`, `nb-pool-close`, `nb-pool-map`, `nb-pool-read`,
    `nb-pool-unmap`, each text its extern's in step 2's `pool.port`; six more
    pins, `PoolRw`, `PoolRwR`, `PoolRwReadR`, `PoolView`, `PoolMapR`,
    `PoolViewReadR`, each `pool.port`'s declaration text, so B0's pins and B9's
    "29 pins in all" (`:162`) each rise by six. (2) §2's census row (`:79`)
    lists the six beside `Pool`, `PoolR` and `PoolReadR`. (3) The literal's
    span (`:163`) grows by seven lines and the `"pool-create"` row's comment is
    E349's text. Phase 148's MR10, MW4 and MW5 then target the leaf by
    themselves.
  - **`E342`**: none. Its SPEC seeds `E339`'s twelve and leaves every row's names
    to that row (`:55`, `:309`); step 4 carries E349's in either order.
- **The outside entries** (`SN41` question 5; design questions 14 and 20), each
  `(no-name <name> "shrednet/SN4" <mark>)`: mark `""` for `pool-map`, `PoolMapR`,
  `pm-r`, `pm-kind`, `pm-size`, `pm-err`, `PoolView`, `PoolViewReadR`, `pvr-r`,
  `pool-view-read`, `pool-view-close`, `nb-pool-map-t`, `nb-pool-unmap-t`,
  `nb-sys-fallocate-t`, `nb-sys-fstat-size-t`, `PoolRw`, `PoolRwR`, `pool-rw-r`,
  `PoolRwReadR`, `prwr-r`, `pool-rw-create`, `pool-rw-write`, `pool-rw-read`,
  `pool-rw-close`, `nb-pool-make-t`, `nb-pool-rw-create-t`, `pm-unsealed`; mark
  `kernel-seal` for `nb-sys-get-seals-t`, `nb-sys-add-seals-t`, whose component
  `seals` is a reserved component word (`E342` SPEC `:149`). 29 in all, step 4's.
- **Owed, the orchestrator's** (design `:806-831`): the owed research to one `FD`
  row; Shard 7's rows (`docs/banks/attack-position.md:237`, `:250`, `:313-319`)
  and the twelve added classes to Shard 7 and `docs/definitions/bug-classes.md`;
  `SN41`'s naming table; the roster rows `SN4`, `SN7`, `native-window/W3`, `W5`,
  `concurrency/CC4` restated for the kinds; `E342`'s citations into the design;
  `sys-face/SF5`'s §2 row.
- **Records the land moves:** E349 to `built` in `docs/elements/catalog.md` and
  `docs/elements/ledger.md`; PRB-230's `pool-create` half closed
  (`records/lenses/problems.md:3011-3023`), the exec half staying `sys-face/SF12`'s;
  `SN3`'s question 11 and Shard 7's kind row closed; `tools/bench/neuron-loop.sh`'s
  pool now allocated at creation, one `fallocate` over `LIM * 4` bytes, which its
  loop's first writes did before.
- **Follow-on:** the build, from step 0, after `E199` and `E339` per the queue;
  `E357`'s bus pair, `shrednet/SN7`; `native-window/W3`.
- **Related:** [[arcs/shrednet-arc]] requirement 1, [[goals/own-web]] condition
  3, [[arcs/parts/shrednet-SN4]], [[decisions/decision-pool-seal-kind]],
  `docs/elements/specs/E339-sock-recv-fd-lowers-one-SPEC.md` (the gate form and
  rules), `docs/elements/specs/E199-sock-send-fd-lowers-tal-SPEC.md`,
  `docs/elements/specs/E338-socket-server-half-lowers-SPEC.md`,
  `docs/elements/specs/E298-cell-kernel-writes-region-buffer-SPEC.md`,
  `docs/elements/specs/E267-pool-read-returns-bytes-alone-SPEC.md`,
  `docs/elements/specs/E262-one-table-every-compiler-known-SPEC.md`,
  `docs/elements/specs/E277-dependent-seat-pure-seat-SPEC.md`, [[banks/memory]],
  [[banks/port]], [[banks/attack-position]] Shard 7.
