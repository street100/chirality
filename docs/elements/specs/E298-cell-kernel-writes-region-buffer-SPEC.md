---
element: E298
slug: cell-kernel-writes-region-buffer
title: **A cell the kernel writes is a region buffer or the crossing's own**
design: arcs/parts/memory-discipline-M16.md
status: audited
updated: 2026-11-08
---

# E298 SPEC: **A cell the kernel writes is a region buffer or the crossing's own**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/memory-discipline-M16.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Code read at `HEAD` `caab75a0`, every cited `lib/` and `prog/` line re-read there. Seven
compile probes ran with the promoted binary, each through `bin/chirality run` contained at
1024 MB, each under 65 MB peak and 1 s, kept under the session scratchpad's `m16/spec/`:
`p5-pollfd.prog` (§3 step 1's `poll.chiral` rewrite on today's floor), `p6-today.prog`
(today's `poll-fds` over the same list), `p7-sentinel-1.prog` and `p7-sentinel-3.prog` (an
8 B poll buffer beside a sentinel, the count at the cell's own and at PRB-177's shape),
`p8-t<timeout>.prog` (six timeouts), `r4-<count>.prog` (`read`'s refined count at -16, 0
and 65536) and `k4-with-buf.prog` (the import collision, §2). The design's probes q1 to q5,
a1, f1 and f2 are under `m16/` beside them.

**Order.** With `E262` either way (`docs/elements/specs/E262-one-table-every-compiler-known-SPEC.md`,
audited, at `design` in `docs/elements/ledger.md:515`; `lib/lowering/tal/known-externs.chiral`
does not exist at `caab75a0`). Whichever builds second carries this element's text in the
leaf's `nb-poll`, `read` and `read-key` rows and their pinned fixtures (design §5 question
6), and the forged-declaration row F1 (§4) flips from its pinned hole to `E262`'s refusal in
that build. Before `E296` and `E297` (design question 9). Independent of `E84` (question 7)
and `E83` (question 8). Every image moves (§2, every image), so this element owes the three
image pins `E265` and `E266` owe, and whichever of the image-moving builds lands second
re-records and re-pins over the first from its own candidate, as `E273` step 2
(`4d82c946`) did.

## 1. Deliverable

- **After this runs:** `nb-poll` is declared
  `(=> (0 s Region) (0 n I64) (Bbuf s n) I64 I64)` in `lib/ports/sock.port`; `nb-sys-poll`
  takes the cell and the timeout, reads `nfds` as the cell's length word over 8, and
  answers `-22` with no syscall for a timeout outside `[-1, 2147483647]`; the routing key
  `poll` is cut; `read` and `read-key` take a count refined
  `(refine I64 (> 0) (< 576460752303423488))`; `poll-fds` and scriba's `stdin-readable`
  fill and scan the poll buffer in place inside a seal; `wait-ms` clamps its timeout to
  `2147483647`; `nb-sys-fcntl` issues `F_GETFD` and `F_SETFD` alone, each at a constant
  command, and answers `-22` for every other command word and `-9` for an fd outside
  `[0, 2147483647]`, with no syscall; the `mmap` and `mprotect` keys are cut and their
  externs leave `lib/ports/process.port`; `nb-signal` stores `sa_handler` from a constant
  of its own, 0 or 1 by arm, and answers `-22` with no syscall for every other handler
  word; and Phase 103 holds each repro as a row with a run mutant, including a reach row
  that refuses any routing key whose wrapper hands one of its own parameters to a kernel
  pointer seat, or stores one into a cell that crosses at such a seat, outside a closed
  admitted table.
- **Chosen shape:** Shape A, the out-buffer a region buffer and the count read off it
  (`docs/arcs/parts/memory-discipline-M16.md:261-275`, the call at `:298-324`). The
  alloc-inside wrappers keep their form (`:303-304`). The raw-address seats take design
  §5 questions 10 to 12: a closed command table at `fcntl`, the `mmap` and `mprotect` keys
  cut, the reach row default-deny (design §2.5, the revisit MD-20). The `signal` key's
  handler is the same class at a stored seat, taken by this SPEC under question 12's rule
  and design §5c class 4, "no program integer reaches a kernel pointer seat" (§2, the
  `nb-signal` row).
- **Non-goals:** the five other caller-cell floor wrappers keep `Bytes` cells and are held
  by reach (question 3, `:311`). A program's own declaration of `nb-poll`, `read`,
  `read-key` or a constructor-bearing `Bbuf` is `E262`'s to refuse (question 6, `:314`).
  `poll2` stays unwired (design §2.1). The path seats' terminator is outside this position
  (Shard 7 class 6, `:338`). A crossing whose kernel write outlives the call is a limit
  (class 8, `:340`).

## 2. What the code forces

### Prior art for the forks this SPEC takes

The design's prior art is pinned now: `records/findings.md` FD-192 (`:5829`) pins OCaml
4.06's `Unix.read` over `bytes`, Xen's `Bytes.of_string` read seat, nix's `poll` over
`&mut [PollFd]` with the slice's length as `nfds`, and Linux v6.12's `fs/select.c`,
`fs/read_write.c` and `include/linux/fs.h`, with no pin contradicting design §2.4. FD-185
(`:5760`) pins the crossing's classes.

This SPEC takes one fork of its own: the reach row is stated default-deny over the kernel's
pointer arguments (the reach row of the table below). Two published shapes meet that fork:
the Linux `sparse` checker's `__user` address space, which refuses a kernel pointer and a
user pointer mixed without a cast, and syzkaller's syscall descriptions, which mark each
pointer argument `in`, `out` or `inout`. A query of `records/findings.md` for `sparse`,
`__user`, `syzkaller` and `taint` finds no row. Both are unpinned and owed to an `FD` row
with `tools/xlat/xlat.sh` pins: `https://www.kernel.org/doc/html/v6.12/dev-tools/sparse.html`
and `https://github.com/google/syzkaller/blob/master/docs/syscall_descriptions_syntax.md`.
The judge's rule stands on the tree's own census and does not lean on either.

A second fork is this SPEC's as well: a program word stored into a struct the kernel reads,
`signal`'s `sa_handler`. nix types the handler as `SigHandler`, four variants, `SigDfl`,
`SigIgn`, `Handler(extern "C" fn(c_int))` and `SigAction(…)`, so an integer has no route
to the seat (read 2026-11-09). Unpinned, owed to the same `FD` row:
`https://docs.rs/nix/latest/nix/sys/signal/enum.SigHandler.html`. The wrapper closes the
handler by construction and R follows stored values (step 1 item 10, step 2).

### The targets

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| the seat, `lib/ports/sock.port:72-74` | `nb-poll` at Shape A's text, plus an import of `memory/buf`, "which the name `Bbuf` needs" (design §6, `:406-407`) | `sock.port` imports `prelude/prelude` and `ports/fd` (`:13-14`). `ports/sock` is imported by the façade `lib/ports/ports.chiral:33`, and 168 files under `lib/`, `prog/` and `tools/test/samples/` outside `_wip/` import the façade or `ports/sock`, `lib/module/resolve.chiral` among them, so `memory/buf` enters the compiler's own closure and every program that names the port floor. `memory/buf`'s five carriers, 23 externs and four defs become names those programs cannot declare. One collision measured: `tools/test/samples/e243/k4_mixed_alias.prog:4` declares `(data Buf …)` and imports `capability/secret`, which imports the façade; with `memory/buf` imported it reads `load: data redeclared: Buf` where Phase 46 expects the peel's line (probe `k4-with-buf.prog`). The fixture is untracked, another lane's Phase 46 (`tools/test/run-tests.sh:410` in the working tree). A collision is a closure property: a root collides when one import closure holds `lib/ports/sock.port` and a declaration of one of the 32 names outside `lib/memory/buf.chiral`. Taken that way over every `.prog`, `.chiral` and `.port` under `lib/`, `prog/` and `tools/test/samples/` outside `_wip/` as a root (288 reach `sock.port`), with fixture text held in strings and shell heredocs grepped as well, the census finds K4 alone; `prog/gate-positivity.chiral:160` names `(data Buf …)` inside a row title and `tools/test/samples/e7/a_buf.chiral` imports nothing (audit census, 2026-11-08) | constrains: step 0 re-runs the closure census; a tracked collision is renamed in the step's commit, an untracked one is reported to its lane by name. The placement stands (§5) |
| `nb-sys-poll`, `lib/lowering/tal/sys.chiral:308-312` | `nfds` the length word over 8, the timeout checked before the call, two run-time arguments (design §4 Shape A, question 5) | three parameters today, `(ti-bptr 3 0)` then `(ti-sys 4 7 (cons 3 (cons 1 (cons 2 nil))))`. The pieces the new body needs are in the file: `ti-blen` reading a cell's length word as a syscall count in `nb-sys-getdents64` (`:645`), `(op-div)` (`:326`), and the two-arm `ti-tcase` on a comparison with tag 0 the true arm (`nb-sys-read`, `:44-47`; `Bool` declares `true` first, `lib/prelude/prelude.chiral:18`) | agrees. The body is in step 1 |
| `nb-rb-loop`'s poll, `sys.chiral:1588-1589` | drops its count argument (design §6, `:410`) | `(ti-const 24 3)` then `(ti-call 25 "nb-sys-poll" (cons 23 (cons 24 (cons 16 nil))))`; the cell is `nb-pollfd3-fill`'s 24 B (`:373-374`), so the length word over 8 is 3, the count it passes today; its timeout is `nb-rb-tmo`'s, `-1` or at most 60000 (`:1480-1484`), inside the bound | agrees. Phase 100 (`tools/test/run-tests.sh:424`) runs this loop and stays green as its regression |
| the `poll` key, `lib/lowering/tal/crossing-wraps.chiral:23` | cut (design question 2) | one line, `(cons (pair "poll"   "nb-sys-poll")`. Its one declaration in the tree is `tools/test/samples/punch/runs_profile_wrapper_alias_poll.prog:2`, `E261`'s P4-4 row (`E262-…-SPEC.md:62`); `E261` is at `design` (`docs/elements/ledger.md:514`) | agrees. With `E262` built the key is gone and the line is no edit. With `E261` built when step 1 runs, step 1 re-pins P4-4 to `extern does not lower` in its commit; otherwise `E261`'s SPEC takes the `revisit`, as `E262-…-SPEC.md:62` records |
| `read`, `lib/ports/fd.port:34`; `read-key`, `lib/ports/tty.port:25` | refined `(> 0)` under `2^59`; every call site a literal (design question 4) | each `(=> I64 I64 Bytes)`. Census at `caab75a0`: 22 `read` sites under `lib/`, `prog/` and `tools/test/` outside `_wip/` (65536 at 19, 4 at `tools/test/samples/e240/open-ro-probe.prog`, 1 at `prog/samples/t1_child_wiring.prog` and `prog/samples/e103_pty_roundtrip.prog`), and `read-key` at 32 at three sites in `prog/scriba/command-loop.chiral` (`:144`, `:189`, `:202`), every one a literal. The refined text refuses `(read 0 -16)` and `(read 0 0)` with `load: cannot prove refinement` and admits `(read 0 65536)` on today's floor (probes `r4-*`) | agrees |
| `lib/runtime/poll.chiral:43-91` | `build-pollfds`, `fill-fds`, `scan-ready`, `scan-go` and `poll-fds` rewritten onto the buffer in a seal, `=>` over `(st s)` (design §6, `:411-413`) | probe `p5-pollfd.prog` carries step 1's rewrite on today's floor, with `nb-poll` at q3's three-argument form since today's wrapper takes `nfds`, and prints `3 ready 3:in 999999:err` over an `/dev/null` fd, the fd 999999 and the fd -1; today's `poll-fds` prints the same line (`p6-today.prog`). Each index is guarded twice at the caller as `bbuf-fill-from` guards (`lib/memory/buf.chiral:78-88`), and the length guarded twice before `bbuf-new` (`:18`, `:59`). The names: `pf-` is taken in scriba (`prog/scriba/command-loop.chiral:821`, `prog/scriba/flow-view.chiral:32`), and `bit?` is `lib/protocol/grid.chiral:57`'s as well as `poll.chiral:28`'s, so scriba cannot import `runtime/poll` and its seat is rewritten in place | constrains: the new helpers are named `pfd-put`, `pfd-get`, `pfd-fill` and `pfd-scan`, a prefix no file uses; `stdin-readable` keeps its own eight-byte buffer, as the design sized it |
| `stdin-readable`, `prog/scriba/command-loop.chiral:168-172` | about 6 lines, a seal around an 8 B buffer (design §6, `:413`) | the module imports the façade (`:16`), so `Bbuf` would arrive through `sock.port`; it imports neither `memory/buf` nor `memory/seal` (`:15-41`). `poll.chiral:9-14` records the class of a module that calls a name it never imported | constrains: `command-loop.chiral` imports `memory/buf` and `memory/seal` by name |
| `wait-ms`, `lib/runtime/supervisor.chiral:58-63` | a clamp at the caller (design question 5) | `(- ms now)` unbounded above; `poll-fds`' only caller is `:120` | agrees |
| every image | "Any image linking `nb-sys-poll` moves", the rest the SPEC's measurement (design §6, `:416-418`) | `link-lib` is the four `wrap-*` routines and `sys-lib` whole (`lib/lowering/tal/sys-linkage.chiral:98-99`), appended to every image by `emit-elf-m` (`lib/lowering/compile-emit.chiral:379`), and `nb-sys-poll-t` sits mid-list (`sys.chiral:2938`), so every byte after it moves in every image, the compiler's own included. The three image pins: Phase 58's `corpus.tsv` `elf-sha256` column (`tools/test/effect-row.sh:39`, `--record`), Phase 61's `Q` (`prog/gate-region-buffer.chiral:331`), Phase 25's `E185_BASE_REV` default `6d9fcd28` (`tools/test/apply-word.sh:147`) | constrains: the change touches emission and the compiler's blob holds `sys-lib`, so the first agreement is `C2 == C3` (`docs/definitions/working-discipline.md:35-41`). The ledger row's "BUILD RULE C1 == C2" (`docs/elements/ledger.md:551`) is wrong for this change; the row's text is the session's edit |
| the reach row's inputs | a judge row reading `crossing-wraps` and `prim2lib-table` and walking each key's wrapper through the TAL call graph, as `census.py` does (design question 3, `:311`) | the tables are importable values: `crossing-wraps` (`crossing-wraps.chiral:13`), `prim2lib-table` (`lib/lowering/tal/erase.chiral:111-156`), `link-lib` (`sys-linkage.chiral:98`), `native-lib` (`lib/lowering/tal/bytes.chiral:812`) and `buf-lib` (`:1007`), each a `List TIFn` over `lib/lowering/tal/ir.chiral:20-55`. A probe program importing them walks the same data the compiler links, and re-resolved over a mutant's scratch `lib/` it walks the mutant's, the way Phase 61 re-resolves `prog/e259-region-buffer.prog` (`tools/test/region-buffer.sh:13-16`) | agrees on the mechanism, and constrains the rule (next row) |
| the reach rule | refused: a key whose wrapper hands a parameter to the written seat of `nb-sys-getdents64`, `nb-sys-wait4`, `nb-sys-clock-gettime`, `nb-sys-pipe` or `nb-sys-nanosleep`, or to a `ti-bput` or `ti-sput`, and any key other than `nb-poll` reaching `nb-sys-poll` with a parameter | the five seats are each a `ti-bptr` of a parameter into a `ti-sys` pointer argument (`sys.chiral:470-476`, `:642-647`, `:223-227`, `:1355-1359`, `:232-237`). An enumeration of those five misses a key wrapper that issues its own `ti-sys` into its parameter. The design's `census.py` counts a register as a pointer only when it comes from `ti-bptr`, follows no `ti-call` result, no `ti-cona` field, no `ti-tcase` bind and no load, and answers a recursive callee `{}` mid-walk. Run with every derivation followed and pointer seats read by position (the audit's `reach_full.py`), the 82 keys at the working tree reach `write` 1 argument 1, `openat` 257 argument 1, `execve` 59 argument 0 (`run-elf`, `raw-proc-spawn`), `connect` 42 argument 1 (`nb-sock-connect-in`), `ioctl` 16 argument 2 at the requests 21506, 21524 and 1074025521 (`TCSETS`, `TIOCSWINSZ`, `TIOCSPTLCK`, each a `ti-const` in its own wrapper, `sys.chiral:548`, `:560`, `:783`), `poll` 7 argument 0 through `poll` and `nb-poll`, the `Pool`'s own mapping through the base word `nb-get-u64` loads from the pool cell (`pool-write` to `nb-copy`'s `ti-bput`, `sys.chiral:1229-1258`; `pool-close` to `nb-pool-zero`'s `ti-bput` and `munmap` 11, `:1288`), and three seats where a program's `I64` is the address: `fcntl` 72 argument 2 (`sys.chiral:214-217`), `mmap` 9 argument 0 (`:99-102`) and `mprotect` 10 argument 0 (`:113-116`). The key `heap-allocated` routes to a machine routine with no TAL body (`lib/lowering/x64/mach.chiral:565-573`). Probe `fc2.prog` (audit scratchpad `aud298/`): `(fcntl 1 16 a)` with `a` the address of an interned literal, `F_GETOWN_EX`, returns 0 and the literal's first eight bytes read NUL; `fc1.prog`, `a` unmapped, returns -14 and the literal is intact. `mm2.prog`: `mmap` with `MAP_FIXED` over the image's own page ends the run at signal 11 | constrains: the judge's rule is §3 step 2's, default-deny over a closed admitted table. The design's five seats and its `nb-sys-poll` clause are each an instance, and its two mutants (a key to `nb-sys-getdents64`, a composite to `nb-sys-wait4`) stay. The three raw-address seats fell outside the design's census (design §2.1's ⚑, `docs/arcs/parts/memory-discipline-M16.md:99-108`). The revisit MD-20 settles them (design §5 questions 10 to 12, `:318-320`), and the next three rows carry them. The rule follows pointer operands alone, so a parameter's value stored into a struct the kernel reads is outside it; the `nb-signal` row carries that |
| `nb-sys-fcntl`, `sys.chiral:211-217` | a closed command table in the wrapper: `F_GETFD` 1 and `F_SETFD` 2, each issued at its own `ti-const` command register; every other command word `-22` and an fd outside `[0, 2147483647]` `-9`, each with no syscall (design question 10) | three parameters passed unchanged, `(ti-sys 3 72 (cons 0 (cons 1 (cons 2 nil))))` (`:216`). The pieces the new body needs are in the file: `(op-eqi)` (`:857`), `(op-lti)` and the two-arm `ti-tcase` as step 1 item 3 uses them. The key's callers pass `F_GETFD` and `F_SETFD` alone: `fd-cloexec?` (`lib/protocol/term.chiral:188-193`) and `tools/test/samples/e121_fcntl.prog:41`, `:45`, which no phase runs (no script under `tools/test/` or `prog/gate-*.chiral` names it). Probes (design §2.2): fc2, `F_GETOWN_EX` writing eight NUL bytes into a literal; fc3 and fc4, the fd and the command truncated to 32 bits, reaching fd 1 and `F_GETFD`; fr1 and fr3, a refined command refusing the def `F_GETFD` | agrees. The body is step 1 item 8 |
| the `mmap` and `mprotect` keys, `crossing-wraps.chiral:26-27`; their externs, `lib/ports/process.port:16-17` | both cut, both externs removed (design question 11) | no caller: `lib/memory/arena.chiral:30` is the one text that calls `mmap`, no file imports it, and it does not load (`load: unknown name a`, probe ar1). The hand-TAL callers `nb-pool-create` (`sys.chiral:1197-1202`, its address a `ti-const 0`) and `nb-arena-commit` (`:146`) call the wrappers by name and stay. `process.port:1` names the module "address space", `:32-35` seats `heap-allocated` beside them, "mmap/mprotect on THIS registry", and `lib/ports/ports.chiral:24` lists both | constrains: step 1 removes the two keys (branch A) or the leaf's two rows (branch B) and the two externs, and re-words the three comment lines. `arena.chiral` stays as it is: it did not load before this change, and its fate is outside this element (§5) |
| `nb-signal`, `sys.chiral:723-737`; the key `signal`, `crossing-wraps.chiral:56` | outside the design's census: design §2.1 and §2.5 name no stored seat. Design §5c class 4 holds "no program integer reaches a kernel pointer seat" | the routine writes parameter 1 as the 8-byte `sa_handler` of a fresh zeroed 152 B `sigaction` cell (`nb-cell-put-i64`, `:733`) and passes the cell to `rt_sigaction` 13 argument 1 (`:736`), `sa_flags` 0. Every call in the tree passes 0 or 1: `prog/scriba/scriba-main.prog:20` `(signal 1 1)`, `tools/test/samples/e241/ignore.chiral:12` `(signal 15 1)`. Probes at `2c415c22` (session scratchpad `aud298b/p/`, each under 60 MB and 1 s): `sg1`, `(signal 10 h)` for `h` 0, 1, 2, 4194304, -1, 0 reads `0 0 0 0 0 0`, so the kernel takes any word; `sg2`, the handler at the load base 4194304 and SIGUSR1 delivered while the program blocks on a read, ends the run at SIGSEGV, rc 139; `sg3`, the handler 1, survives the delivery and prints `after`; `sg4`, `(signal 10 1)` then `(signal 10 4194304)`, reads `0 0` and ends at rc 139. With `sa_flags` 0 the kernel cannot build a signal frame for a handler, so no handler other than 0 or 1 has a sound form here, and the runtime installs none. The stored reach, the rule's derivation carried through `ti-bput`, `ti-sput`, `ti-cona` and callee store summaries into a cell whose pointer crosses (audit `aud298b/stored.py` over the source): `signal` param 1 stored to `rt_sigaction` 13 argument 1, `run-elf` and `raw-proc-spawn` param 0 stored to `execve` 59 argument 1, `sock-connect` param 0 stored to `connect` 42 argument 1; each of the last three a seat the kernel reads | constrains: step 1 item 10 closes the handler, each arm storing its own `ti-const`; step 2's rule takes the stored clause with the last three admitted by key. Over a scratch copy of `lib/lowering/tal/` carrying items 4, 8 and 10, the two scripts read 79 keys, the direct reach inside the admitted table with `fcntl` through its clause, and the stored reach the three admitted entries alone |
| `E262`'s row count | either order (design question 13) | `E262`'s B0 counted "the 43 `cross` rows in `crossing-wraps`' less `poll`" at its revisit; the 44-row literal (`crossing-wraps.chiral:14-57`) less `poll`, `mmap` and `mprotect` is 41, and `E262`'s B0 now reads 41 and 82 in all (`docs/elements/specs/E262-one-table-every-compiler-known-SPEC.md:151-152`) | constrains: whichever builds first cuts the two keys; branch B finds no `mmap` or `mprotect` row in the leaf |
| `E262`'s state | either order (question 6) | `E262` at `design`, its leaf absent | constrains: step 0 reads the state and picks branch A (`E262` not built) or branch B (built). Branch B edits the leaf's three rows in place of the port lines alone, skips the `crossing-wraps` line, and writes F1 as `E262`'s refusal from the start |
| the phase number | the next free | `run_phase` ends at 100 (`tools/test/run-tests.sh:424`); Phases 101 and 102 are named by the `E296` and `E297` SPECs (`E297-constant-cells-constructor-value-built-SPEC.md:118`), Phase 104 by `docs/arcs/parts/lowering-and-emit-LE45.md:438` and `E299`'s SPEC, and Phase 105 by `docs/arcs/parts/memory-discipline-M17.md:265`; no file names Phase 103 but this one and `E262`'s note on it | constrains: Phase 103, re-checked at step 0 as the lowest number above every claim in `docs/`, `records/`, `tools/`, `.planning/` and `prog/` |
| registration | the gate is a new phase | `prog/gate-registration.chiral:43-49`: G9 lists every top-level `prog/*.prog` no phase reaches | agrees: the front end names `prog/e298-reach.prog`, which is the reach G9 reads |

- **Constraints carried into §3:** the namespace census at step 0; the `pfd-` names; scriba
  imports `memory/buf` and `memory/seal` by name; the build rule's first agreement at
  `C2 == C3`; the three image pins; the reach rule default-deny; the branch on `E262`; the
  `E261` P4-4 re-pin if `E261` is built; Phase 103; the `fcntl` table at constant command
  registers; the `mmap` and `mprotect` cut with their comments; `E262`'s count at 41; the
  `signal` handler closed to constants and R's stored clause.
- **Refusals:** one. Design §2.1 (`docs/arcs/parts/memory-discipline-M16.md:93-97`) says
  only `nb-sys-poll` among the keys' targets hands a parameter to a syscall that writes it.
  `fcntl`, `mmap` and `mprotect` hand a program's `I64` to an address seat (§2, the reach
  rule; probe `fc2.prog`). ⚑ Answered 2026-11-08 by the revisit MD-20: the design now
  carries the three seats (design §2.1's ⚑, §2.5, questions 10 to 13), and this SPEC
  follows it.

## 3. Change plan (ordered, commit-sized)

Two commits and one promotion. Step 1 is compiler source; step 2 is the gate and the doc
tier and touches no file in `prog/compiler.prog`'s closure. The build runs in a worktree of
`HEAD` under the session scratchpad, so another lane's working-tree hunks
(`tools/test/run-tests.sh:410`, `tools/test/samples/e243/`) never enter it.

### Step 0: re-checks, no commit

- Phase 103 free, by the rule in §2.
- `E262`'s and `E261`'s states in `docs/elements/ledger.md`, and whether
  `lib/lowering/tal/known-externs.chiral` exists: branch A or B.
- The namespace census of §2's first row re-run over the build's `HEAD`, by closure, each
  hit named. At `caab75a0` the one hit is `tools/test/samples/e243/k4_mixed_alias.prog:4`,
  untracked, Phase 46's; if its lane has committed it, step 1 renames its `Buf` to a name
  outside the 32 and re-pins K4's expected line where that line names the type.
- Every line cited in §2 re-read; a moved line is re-pinned in the commit and not
  re-decided.
- The address-seat census re-run over the build's `HEAD`: every call of `fcntl`, `mmap`
  and `mprotect` under `lib/`, `prog/` and `tools/test/` outside `_wip/`. At `5517d520`
  `fcntl` is called at `F_GETFD` and `F_SETFD` alone (§2), and `mmap` only from
  `lib/memory/arena.chiral:30`. A new call at another command, or of `mmap` or `mprotect`
  from a module some root imports, stops the step and returns to the design. The same
  census for `signal`: at `2c415c22` every call passes 0 or 1 (§2, the `nb-signal` row); a
  call at another handler word stops the step.
- Phase 25's R6, Phase 61's `Q` and Phase 58 green with the promoted binary, read into the
  baseline, since step 1 moves all three.
- The gate-check baseline saved for the suite, ledger-lint and the lens check.
- With the promoted binary: §4's subjects compiled and run, each reading its *today*
  column. This is the run of the mutant "this element absent" for every S, N, Q and T row.
  The scriba fixture's peak memory and time recorded beside Phase 7's scriba root.

### Step 1: the seat, the wrappers, the refinements, the callers, the keys

- **Target:** `lib/ports/sock.port`, `lib/ports/fd.port`, `lib/ports/tty.port`,
  `lib/ports/process.port`, `lib/ports/ports.chiral` (a comment line),
  `lib/lowering/tal/sys.chiral`, `lib/lowering/tal/crossing-wraps.chiral` (branch A),
  `lib/lowering/tal/known-externs.chiral` (branch B), `lib/runtime/poll.chiral`,
  `lib/runtime/supervisor.chiral`, `prog/scriba/command-loop.chiral`,
  `tools/test/samples/e39/corpus.tsv`, `prog/gate-region-buffer.chiral` (`Q`'s want).
- **Change:**
  1. `sock.port`: `(import "memory/buf")` after `:14`; `:72-74` becomes
     `(extern nb-poll (=> (0 s Region) (0 n I64) (Bbuf s n) I64 I64))` under a comment
     naming the arguments (buffer, timeout) and the count read off the buffer.
  2. `fd.port:34`: `(extern read (=> I64 (refine I64 (> 0) (< 576460752303423488)) Bytes))`.
     `tty.port:25`: `read-key` the same.
  3. `sys.chiral:308-312`, the header comment rewritten and the body:
     ```
     (def nb-sys-poll-t TIFn
       (ti-fn "nb-sys-poll" 2 12
         (t-seq (ti-const 2 -1)
         (t-seq (ti-prim 3 (op-lti) 1 2)
         (ti-tcase 3 false
           (cons (pair (pair 0 nil) (t-seq (ti-const 4 -22) (ti-ret 4)))
           (cons (pair (pair 1 nil)
             (t-seq (ti-const 5 2147483647)
             (t-seq (ti-prim 6 (op-lti) 5 1)
             (ti-tcase 6 false
               (cons (pair (pair 0 nil) (t-seq (ti-const 4 -22) (ti-ret 4)))
               (cons (pair (pair 1 nil)
                 (t-seq (ti-blen 7 0)
                 (t-seq (ti-const 8 8)
                 (t-seq (ti-prim 9 (op-div) 7 8)
                 (t-seq (ti-bptr 10 0)
                 (t-seq (ti-sys 11 7 (cons 10 (cons 9 (cons 1 nil))))
                   (ti-ret 11)))))))
               nil))
               none))))
           nil))
           none)))))
     ```
     The register count is the body's; `lib/lowering/tal/check.chiral` reads it at step 1's
     candidate. `nb-rb-loop` (`:1588-1589`): `(t-seq (ti-const 24 3)` removed and the call
     reads `(cons 23 (cons 16 nil))`.
  4. Branch A: `crossing-wraps.chiral:23` removed. Branch B: the leaf's `nb-poll`, `read`
     and `read-key` rows take the texts of items 1 and 2 and their pinned fixtures move
     with them. With `E261` built: P4-4 re-pinned to `extern does not lower: poll`.
     Branch A: `crossing-wraps.chiral:26-27`, the `mmap` and `mprotect` rows, removed as
     well. Branch B: `E262`'s B0 writes 41 cross rows with no `mmap` or `mprotect` row
     (§2); step 0 reads the leaf, and a row found there is removed. Neither names a type,
     so no pin moves.
  5. `poll.chiral`: `(import "memory/buf")` and `(import "memory/seal")`; `build-pollfds`,
     `fill-fds`, `scan-ready` and `scan-go` (`:40-77`) replaced by `pfd-put`, `pfd-get`,
     `pfd-fill` and `pfd-scan`; `poll-fds` (`:81-91`) rewritten. The text is probe
     `p5-pollfd.prog`'s, with `nb-poll`'s call at the new arity, `(nb-poll s nb bb timeout)`:
     - `pfd-put (=> (row (st s)) (0 s Region) (w n I64) (Bbuf s n) I64 I64 Unit)`: index
       `j` guarded `(<i j 0)` and `(<i j n)`, then `(bbuf-put s n bb j (band v 255))`.
     - `pfd-get`, the same guards, `(bbuf-get s n bb j)`, else 0.
     - `pfd-fill` writes entry `i` at `off = 8i`: the four bytes of `(band fd 4294967295)`
       little-endian by division, so a negative fd is its two's-complement word as
       `bput-u32-le` writes it today (`poll.chiral:52`), and `events` 1 at `off + 4`.
     - `pfd-scan` walks while `(<i (+ off 7) n)`, reads the fd from four bytes and
       `revents`' low byte at `off + 6` as `scan-go` does (`:66-77`), and keeps
       `decode-revents`.
     - `poll-fds` binds `nb` as `(* 8 (length I64 fds))` once, guards it `(<i nb 0)` and
       `(<i nb 576460752303423488)`, each refused arm `(poll-err 22)`, then
       `(seal PollR (row top) (lam (s u) …))` holding `bbuf-new`, the fill, the call and
       the scan. The header comment (`:1-4`, `:40-41`, `:55-56`, `:79-80`) is rewritten to
       say the buffer is written in place by the program and the kernel; the
       `lowering/tal/bytes` import stays, since importers may lean on it.
  6. `supervisor.chiral:58-63`: the positive arm returns `(- ms now)` clamped to
     `2147483647`, with a comment naming poll's `int` and the wrapper's refusal.
  7. `command-loop.chiral`: `(import "memory/buf")` and `(import "memory/seal")` beside
     `:15-16`; `stdin-readable` (`:168-172`) becomes a seal at `(row top)` holding
     `(bbuf-new s 8 0)`, `(bbuf-put s 8 bb 4 1)` (fd 0 is the zero fill), the call
     `(nb-poll s 8 bb ms)` and `(<i 0 rc)`; its comment keeps the pollfd layout.
  8. `sys.chiral:211-217`, the header comment rewritten to name the closed table, the fd
     bound and the refusal codes, and the body:
     ```
     (def nb-sys-fcntl-t TIFn
       (ti-fn "nb-sys-fcntl" 3 14
         (t-seq (ti-const 3 0)
         (t-seq (ti-prim 4 (op-lti) 0 3)
         (ti-tcase 4 false
           (cons (pair (pair 0 nil) (t-seq (ti-const 5 -9) (ti-ret 5)))
           (cons (pair (pair 1 nil)
             (t-seq (ti-const 6 2147483647)
             (t-seq (ti-prim 7 (op-lti) 6 0)
             (ti-tcase 7 false
               (cons (pair (pair 0 nil) (t-seq (ti-const 5 -9) (ti-ret 5)))
               (cons (pair (pair 1 nil)
                 (t-seq (ti-const 8 1)
                 (t-seq (ti-prim 9 (op-eqi) 1 8)
                 (ti-tcase 9 false
                   (cons (pair (pair 0 nil)
                     (t-seq (ti-sys 10 72 (cons 0 (cons 8 (cons 2 nil)))) (ti-ret 10)))
                   (cons (pair (pair 1 nil)
                     (t-seq (ti-const 11 2)
                     (t-seq (ti-prim 12 (op-eqi) 1 11)
                     (ti-tcase 12 false
                       (cons (pair (pair 0 nil)
                         (t-seq (ti-sys 13 72 (cons 0 (cons 11 (cons 2 nil)))) (ti-ret 13)))
                       (cons (pair (pair 1 nil) (t-seq (ti-const 5 -22) (ti-ret 5)))
                       nil))
                       none))))
                   nil))
                   none))))
               nil))
               none))))
           nil))
           none)))))
     ```
     Each arm issues the syscall with the command register its own `ti-const` made, so the
     reach row reads the command off the routine (step 2). The argument crosses whole in
     both arms: `F_GETFD` ignores it and `F_SETFD` keeps bit 0 (design question 10). The
     register count is the body's, read by `lib/lowering/tal/check.chiral` at the candidate.
  9. `process.port:16-17` removed, `:1`'s "address space" dropped from the module line, and
     `:32-35` re-worded to seat `heap-allocated` with `exit`, `halt` and `signal`;
     `ports.chiral:24` drops `mmap / mprotect`. `process.port:18`'s comment, which says
     `signal` returns the old handler, re-worded to the routine's answer: 0 or `-errno`
     (`oldact` is 0, `sys.chiral:736`), and `-22` for a handler other than 0 or 1.
  10. `sys.chiral:723-737`, the header comment rewritten to name the two handlers and the
     refusal, and the body:
     ```
     (def nb-signal-t TIFn
       (ti-fn "nb-signal" 2 13
         (t-seq (ti-const 2 0)
         (t-seq (ti-prim 3 (op-eqi) 1 2)
         (ti-tcase 3 false
           (cons (pair (pair 0 nil)
             (t-seq (ti-const 4 152)
             (t-seq (ti-bnew 5 4)
             (t-seq (ti-call 6 "nb-cell-put-i64" (cons 5 (cons 2 (cons 2 nil))))
             (t-seq (ti-bptr 7 5)
             (t-seq (ti-const 8 8)
             (t-seq (ti-sys 9 13 (cons 0 (cons 7 (cons 2 (cons 8 nil)))))
               (ti-ret 9))))))))
           (cons (pair (pair 1 nil)
             (t-seq (ti-const 10 1)
             (t-seq (ti-prim 11 (op-eqi) 1 10)
             (ti-tcase 11 false
               (cons (pair (pair 0 nil)
                 (t-seq (ti-const 4 152)
                 (t-seq (ti-bnew 5 4)
                 (t-seq (ti-call 6 "nb-cell-put-i64" (cons 5 (cons 2 (cons 10 nil))))
                 (t-seq (ti-bptr 7 5)
                 (t-seq (ti-const 8 8)
                 (t-seq (ti-sys 9 13 (cons 0 (cons 7 (cons 2 (cons 8 nil)))))
                   (ti-ret 9))))))))
               (cons (pair (pair 1 nil) (t-seq (ti-const 12 -22) (ti-ret 12)))
               nil))
               none))))
           nil))
           none)))))
     ```
     Each arm stores the handler from its own `ti-const`, register 2 for `SIG_DFL` and 10
     for `SIG_IGN`, so no parameter reaches the cell (step 2, the stored clause). Sibling
     arms reuse registers 4 to 9, as `nb-pool-read` reuses 9 to 12 (`sys.chiral:1263`).
     The signal number crosses unchanged; its width is PRB-202's class (§5).
- **Order inside the step:**
  1. Edit items 1 to 10 and the `nb-rb-loop` line, in one tree.
  2. Run the BUILD RULE in full ([[working-discipline]]): `C1` from the
     promoted binary, then `C2`, `C3`, a non-empty check before every `cmp`, a stop at
     `C4`. The first agreement expected is `C2 == C3` (§2, every image).
  3. With the candidate: Phase 7 green (every root compiles, scriba's and the `e42`
     supervisor samples among them); Phase 100 green; `effect-row.sh --record` re-records
     `corpus.tsv` and the diff moves only `elf-sha256`; `Q` re-pinned from the candidate
     with a note in the `E273` form (`gate-region-buffer.chiral:557-561`); §4's subjects
     each reading their *after* column; the suite green beside step 0's baseline, Phase 25
     alone red and at R6 alone, which step 2 closes.
  4. Promote.
- **Size:** `sock.port` 3 lines, `fd.port` 1, `tty.port` 1, `sys.chiral` about 75
  (`nb-sys-poll` from 5 lines to about 20, `nb-rb-loop` 2, `nb-sys-fcntl` from 4 lines to
  about 32, `nb-signal` from 10 lines to about 32), `crossing-wraps.chiral` 3,
  `process.port` about 7, `ports.chiral` 1,
  `poll.chiral` about 55 of its lines replaced, `supervisor.chiral` 3, `command-loop.chiral`
  about 10; `corpus.tsv` re-recorded; `Q` re-pinned with a note. M.
- **Commit:** one, by pathspec, naming `C2 == C3`, the branch taken and the namespace
  census.

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same blob until two
> consecutive agree, a non-empty check before every `cmp`, a stop at `C4`. A comment-only
> edit counts.

### Step 2: Phase 103, the base revision, the doc tier

- **Target:** `tools/test/kernel-out-buffer.sh` (new), `prog/gate-kernel-out-buffer.chiral`
  (new), `prog/e298-reach.prog` (new), `tools/test/samples/e298/*.prog` (new),
  `tools/test/run-tests.sh` (one `run_phase 103` line), `tools/test/apply-word.sh`
  (`E185_BASE_REV`'s default `:147` and the header naming it, `:36-41`); the doc tier
  below.
- **Change:**
  - The front end on Phase 61's pattern (`tools/test/region-buffer.sh:30-150`): fixtures
    resolved once under `lib:prog`; `prog/e298-reach.prog` resolved over `lib/` and over
    each reach mutant's scratch `lib/`; the lib-only mutants (§4) re-resolve their
    fixtures over a scratch `lib/` and compile with the compiler under test; the eleven
    compiler mutants each build a compiler from `prog/compiler.prog` over a scratch `lib/`
    with its edit, through the same `edit` helper that refuses a needle matching other
    than once (`:59-67`).
  - Row X1's address, in two passes. A literal's address moves with the image, so the
    front end compiles X1's fixture once with the placeholder address `4000000`, finds the
    marker literal's one file offset in the ELF, adds the load segment's
    `p_vaddr - p_offset` (`lib/lowering/x64/elf.chiral:28`, `:72`), writes that address
    into the fixture over the placeholder, compiles again and checks the marker's offset
    did not move. Both numbers are seven digits under `2^31`, so the immediate's encoding
    keeps its width. A marker found other than once, or moved, is the row's failure line.
    Each compiler mutant runs the same two passes with its own compiler.
  - Row G3's delivery. The front end starts G3's fixture with stdin a FIFO it holds open,
    waits for the fixture's first line, sends `SIGUSR1` to that pid, closes the FIFO and
    reads the exit status, as probe `sg4` ran (§2, the `nb-signal` row). The fixture
    blocks on `(read 0 1)` until the close, so the signal lands inside the read.
  - `prog/e298-reach.prog` imports `lowering/tal/sys-linkage`, `lowering/tal/erase` and
    `lowering/tal/bytes`; it builds one table of routines from `link-lib`, `native-lib` and
    `buf-lib`, a summary per routine as a fixpoint over `ti-call`s (the set of its
    parameter indices that reach a written seat, each with its seat), and prints one line
    per key of `crossing-wraps` and `prim2lib-table`, then `reach ok keys=<k>` or
    `reach bad <key> -> <routine>: param <i> to <seat>` for each offender. The rule:
    - **Derived.** A register derives from parameter `p` when it is `p`; when it is the
      result of `ti-bptr`, `ti-prim` (any operator), `ti-cona`, `ti-bget` or `ti-sget`
      with a derived operand; when a `ti-tcase` arm binds it from a derived scrutinee;
      and when it is a `ti-call`'s result and the callee's return summary holds that
      argument's index. Each routine's two summaries, the parameters reaching each written
      seat and the parameters reaching its `ti-ret`, are one least fixpoint over the whole
      call graph, iterated to no change, so a recursive callee is never read half-built.
    - **Written seat.** A `ti-bput` or `ti-sput` pointer; a `ti-sys` argument at a pointer
      position of its syscall, from a table in the probe of every number the floor issues
      (38 at the working tree), x86-64 positions (`read` 0 argument 1, `poll` 7 argument 0,
      `wait4` 61 arguments 1 and 3, and so on); a number absent from the table counts every
      argument as a pointer.
    - **Admitted.** A key passes when every (parameter, seat) its routine reaches is in
      the closed table: `write` 1 argument 1, `openat` 257 argument 1, `execve` 59
      argument 0, `connect` 42 argument 1, `ioctl` 16 argument 2 where the request
      argument is a `ti-const` of 21506, 21524 or 1074025521 in the same routine (any
      other request, constant or computed, is refused), `fcntl` 72 argument 2 for the key
      `fcntl` alone where the command argument of that `ti-sys` is a register the same
      routine defines by `ti-const` 1 or 2 (design question 12), `poll` 7 argument 0
      for the key `nb-poll` alone, and, for the keys `pool-write` and `pool-close` alone,
      the `Pool`'s own mapping (`ti-bput`, and `munmap` 11 argument 0). Admission is by
      key, so a second key routed to an admitted routine is refused (MX6).
    - **Stored.** A parameter's value reaches a seat as stored when a register derived
      from it is the value operand of a `ti-bput` or `ti-sput`, a field of a `ti-cona`,
      or an argument a callee's store summary writes into another argument's cell or
      into the cell it returns, and that cell's pointer, directly, through `ti-bptr` or
      as an argument a callee's summary hands on, is a `ti-sys` pointer argument. The
      store and stored-reach summaries join the same least fixpoint. Admitted stored
      seats, by key: `execve` 59 argument 1 for `run-elf` and `raw-proc-spawn` (the argv
      array the routine builds) and `connect` 42 argument 1 for `sock-connect` (the path
      copied into its `sockaddr_un`), each a seat the kernel reads. Any other stored
      seat prints `reach bad <key> -> <routine>: param <i> stored to <seat>`. After step 1
      item 10 `signal` stores a `ti-const` and reaches no stored seat.
    - **Machine routine.** A key whose routine is in no TAL table and is a label of the
      x64 `fin` block prints `reach machine <key>`; at the working tree that is
      `heap-allocated` alone (`lib/lowering/x64/mach.chiral:565-573`). Any other key whose
      routine is in no table is `reach bad <key>: no routine`.
    - **Raw-address seats.** No entry admits `mmap` 9 argument 0 or `mprotect` 10
      argument 0 for any key, and `fcntl` 72 argument 2 passes only through the clause
      above. After step 1 no key reaches `nb-sys-mmap` or `nb-sys-mprotect`:
      `pool-create` reaches `mmap` 9 with the address a `ti-const 0`, which derives from no
      parameter (`sys.chiral:1197-1202`). R's want is §4's.
  - The judge, `prog/gate-kernel-out-buffer.chiral`, on `prog/gate-region-buffer.chiral`'s
    form: every row, every mutant and every red set predicted in its header and compared,
    every deadline through `gj-run`.
  - `apply-word.sh`'s default moved to step 1's commit, with the note naming the eighth
    image-moving promotion.
  - Doc tier: `docs/elements/ledger.md:551` to `built`, its Check re-read against §4 and the
    build rule's `C2 == C3`; `docs/definitions/status-ledger.md` the rung; PRB-177, PRB-195
    and PRB-198 in `records/lenses/problems.md` (`:2452`, `:2674`, `:2701`) each with its
    `owner:` naming `E298` and Phase 103, PRB-195's state stating the declaration route
    that stays open until `E262` in branch A; PRB-201 (`:2734`) to `FIXED` with its
    `owner:` naming Phase 103's X and M rows; PRB-203 (`:2752`) to `FIXED` naming the G
    rows and the stored clause; `docs/banks/attack-position.md` Shard 7
    classes 1, 2, 4 and 5 re-pointed to Phase 103; the roster row
    (`docs/arcs/memory-discipline-arc.md:240`) to `built`.
- **Size:** front end about 200 lines with X1's two passes, judge about 440, reach probe
  about 200 with the stored clause, 38 fixtures of 8 to 25 lines each; `apply-word.sh` 4; doc rows. M.
- **Commit:** one, by pathspec, naming every row's result and every mutant's red set.

## 4. Conformance gate

- **Baseline:** no Phase 103. Each subject reads its *today* column on the promoted binary
  (step 0); the measured ones are marked with their probe.
- **Expected:** Phase 103 green on one line, every row `ok`, every mutant at its red set;
  Phases 7, 25, 58, 61 and 100 green with the promoted candidate; every other phase at its
  baseline.
- **Named phase:** Phase 103, "a cell the kernel writes is a region buffer or the
  crossing's own (E298)", `tools/test/kernel-out-buffer.sh`, judged by
  `prog/gate-kernel-out-buffer.chiral`.

Every fixture opens `/dev/null` with `open-ro` where it polls, an fd the kernel reports
`POLLIN` ready at once, so no row waits on its timeout; a fixture prints `S` for its own
opened fd, so the row does not depend on the child's fd numbering. "Refused" is exit 1, no
stdout, and stderr holding the line named, measured on step 1's candidate and pinned.

| row | subject | today (promoted binary) | after | Shard |
|---|---|---|---|---|
| S1 | PRB-195's literal: X16's `alias1`, `ports/sock` imported, `(nb-poll (str->bytes "00000000") 1 0)` then the literal printed | compiles, prints `000000 \0` (`docs/arcs/parts/emitted-speed-X16.md:146`) | refused at check | 7.2 |
| S2 | a `Bytes` at the seat at the new arity, `(nb-poll s 8 (str->bytes "00000000") 0)` inside a seal | refused (arity) | refused at check, the type line | 7.2 |
| S3 | q2: `(extern poll (=> Bytes I64 I64 I64))` declared, called on `"00000000"`, the literal printed | rc 0, `000000 ^@` (design §2.2) | refused, `extern does not lower: poll` in the skip chain | 7.2 |
| N1 | PRB-177's count: an 8 B `Bbuf` with the `/dev/null` entry, then a 16 B sentinel filled with `A`, both in one seal; `(nb-poll s 8 bb 0)`; prints `rc`, `revents` and the sentinel | at q3's form with the count 1: `rc=1 rev=1 sentinel=AAAAAAAAAAAAAAAA` (`p7-sentinel-1`) | `rc=1 rev=1 sentinel=AAAAAAAAAAAAAAAA` | 7.1, 1.2, 1.3 |
| N2 | `bbuf-used` to 0 before the call | not expressible today | `rc=0 rev=0` | 7.1, 1.4 |
| Q1 | PRB-198: `(read 0 -16)` | exit 139 (q4) | refused, `load: cannot prove refinement` (`r4--16`) | 7.1 |
| Q2 | `(read 0 0)` | compiles | refused, the same line (`r4-0`) | 7.1 |
| Q3 | `(read-key 0 -16)` | compiles | refused, the same line | 7.1 |
| Q4 | `(read-key 0 0)` | compiles | refused, the same line | 7.1 |
| QC | controls: `(read 0 65536)` and `(read-key 0 32)`, stdin at end of file | `len=0` (`r4-65536`) | `len=0` each | |
| T1 | timeout -2 over the ready entry | `rc=1 rev=1` (`p8-t-2`) | `rc=-22 rev=0`: no syscall, since a ready fd's `revents` stays 0 | 7.5 |
| T2 | timeout 2147483648 | `rc=1 rev=1` (`p8-t2147483648`) | `rc=-22 rev=0` | 7.5 |
| T3 | timeout 4294967296 | `rc=1 rev=1` (`p8-t4294967296`) | `rc=-22 rev=0` | 7.5 |
| T4 | timeouts -1, 0 and 2147483647 | `rc=1 rev=1` each (`p8-*`) | `rc=1 rev=1` each | 7.5 |
| P1 | `poll-fds` over the `/dev/null` fd, 999999 and -1, timeout 0 | `ready S:in 999999:err` (`p6-today`) | the same line | 1.5, 1.16 |
| P2 | `poll-fds` over the `/dev/null` fd alone, timeout 4294967296 | `ready S:in` | `err 22`: the refusal reaches the caller as `poll-err 22` | 7.5, 7.7 |
| P3 | scriba's `stdin-readable 0`, the fixture importing `scriba/command-loop`, stdin at end of file (`POLLHUP`) | `true` | `true` | |
| W1 | `wait-ms` over one alarm at 1099511627776 with `now` 0 | 1099511627776 | 2147483647 | 7.5 |
| W2 | controls: an alarm at 5000 with `now` 1000; no alarm | 4000; -1 | 4000; -1 | |
| E1 | `nb-poll` called inside a seal in a `->` def | refused (row) | refused, the effect line | 7.9 |
| R | `prog/e298-reach.prog` over `lib/` | `reach bad` for `poll` (param 0 to `poll` 7), `fcntl` (param 2 to `fcntl` 72), `mmap` (param 0 to `mmap` 9) and `mprotect` (param 0 to `mprotect` 10), and `signal` (param 1 stored to `rt_sigaction` 13); `reach machine heap-allocated` (audit `reach_full.py` and `aud298b/stored.py`, the same rule over the source) | `reach machine heap-allocated` and `reach ok keys=<k>`, `k` the key count at step 1: 79 at `caab75a0`'s 82, with `poll`, `mmap` and `mprotect` cut; `fcntl` passes through its clause and `signal` stores constants (both scripts over a scratch copy carrying items 4, 8 and 10, §2) | 7.2, 7.4 |
| F1 | the forged declaration, probe `f2-forge-own.prog` at the new text: no `memory/buf`, the program's own `(data Bbuf ((s Region) (n I64)) (mkbb (b Bytes)))` and `nb-poll` at item 1's text, `(nb-poll s 1000 (mkbb (str->bytes "00000000")) 0)` in a seal, the literal printed | loads and runs, rc 0 (design §2.2) | branch A: loads, rc 0, and the literal prints intact, the load being the hole, pinned with the comment form `prog/gate-let-escape.chiral:204` uses ("pinned … until E262 re-pins it"); with `E265` built before this element, the literal prints rewritten as S1's *today* does. Branch B: refused at load with `E262`'s pin line | 7.3, 7.4 |
| X1 | PRB-201's write, probe `fc2.prog`: the literal `"ZZZZZZZZQQQQQQQQ"` printed, `(fcntl 1 16 <its address>)` (`F_GETOWN_EX`), the result and the literal printed again; the address by step 2's two passes | `0`, and the literal's first eight bytes read NUL (fc2 at `5517d520`) | `-22`, the literal intact | 7.1, 7.2, 7.4 |
| X2 | truncated words, probes `fc3.prog` and `fc4.prog`: `(fcntl 1 4294967297 0)`, `(fcntl 4294967297 1 0)`, `(fcntl -4294967295 1 0)` | `0 0 0`: each reaches fd 1 at `F_GETFD` | `-22 -9 -9` | 7.5 |
| X3 | controls over the `/dev/null` fd `S`: `(fcntl S 2 1)`, `(fcntl S 1 0)`, `(fd-cloexec? S)`, `(fcntl S 2 0)`, `(fcntl S 1 0)`, `(fcntl 999 1 0)` | `0 1 1 0 0 -9` (`rev298/x3.prog`) | the same | 7.7 |
| X4 | commands outside the table over `S`: `F_GETFL` 3, `F_GETOWN_EX` 16 at address 0, `F_DUPFD_CLOEXEC` 1030 | `32768 -14 4` (`x3.prog`) | `-22 -22 -22` | 7.1, 7.4 |
| M1 | probe `mm2.prog`: `ports/process` imported, `(mmap 4259840 4096 3 50 -1 0)`, `MAP_FIXED` over the image's page | SIGSEGV, rc 139 (mm2) | refused, `load: unknown name mmap` | 7.1, 7.2, 7.4 |
| M2 | M1 with the program's own `(extern mmap (=> I64 I64 I64 I64 I64 I64 I64))` and no `ports/process` | SIGSEGV, rc 139 (`rev298/mm3.prog`) | refused, `extern does not lower: mmap` | 7.2, 7.3 |
| M3 | `(mprotect 4259840 4096 1)` on the image's page, through `ports/process` and through the program's own `(extern mprotect (=> I64 I64 I64 I64))` | SIGSEGV, rc 139, each (`rev298/mp1.prog`, `mp2.prog`) | refused, `load: unknown name mprotect` and `extern does not lower: mprotect` | 7.2, 7.3, 7.4 |
| G1 | handler words outside the two: `(signal 10 2)`, `(signal 10 4194304)`, `(signal 10 -1)` | `0 0 0` (`aud298b/p/sg1.prog`) | `-22 -22 -22` | 7.1, 7.4 |
| G2 | controls: `(signal 10 0)`, `(signal 10 1)`, `(signal 10 0)` | `0 0 0` (`sg1`) | the same | |
| G3 | PRB-203's jump, probe `sg4`: `(signal 10 1)`, then `(signal 10 4194304)`, both printed, then `(read 0 1)` while the front end sends `SIGUSR1` (step 2) | `0 0 set`, then SIGSEGV, rc 139 | `0 -22 set`, `after`, rc 0: the disposition stays `SIG_IGN` | 7.2, 7.4 |

`R`'s *today* line is the audit's run of step 2's rule over the source; step 0 reads it from
the probe. F1's after column in branch A follows `mkbb`'s representation: while `E265` is
unbuilt (`docs/elements/ledger.md:518`, `design`) the boxed one-field cell has its tag word,
0, where the wrapper reads the length, so `nfds` is 0 and the kernel writes nothing; under
`E265`'s transparent type the cell is the literal's own 8 B, `nfds` is 1, and the kernel
writes `revents` into the literal. Step 0 reads `E265`'s state and the judge pins that
branch's line, so the row predicts its want and the forge stays named as `E262`'s hole.

**Mutants.** Each is run, and each red set is predicted in the judge and compared.

| mutant | edit | builds | red |
|---|---|---|---|
| MS1 | `sock.port`'s `nb-poll` back at `(=> Bytes I64 I64 I64)` | fixtures over a scratch `lib/` | S1 compiles |
| MS2 | `sock.port`'s seat at `Bytes` with the new arity, `(=> (0 s Region) (0 n I64) Bytes I64 I64)` | the same | S2 compiles |
| MR1 | `fd.port`'s refinement dropped | the same | Q1, Q2 compile |
| MR2 | `tty.port`'s refinement dropped | the same | Q3, Q4 compile |
| MP1 | `pfd-fill` writes `events` at `off + 5` | the same | P1 reads `ready 999999:err`: `/dev/null`'s `POLLWRNORM` lands at byte 7 |
| MP2 | `pfd-scan` reads `revents` at `off + 7` | the same | P1 reads `ready ` with no entry: both `revents` sit in the low byte, so the high byte reads 0 while `rc` is 2 |
| MW1 | `wait-ms`'s clamp dropped | the same | W1 reads 1099511627776 |
| MC1 | `stdin-readable` compares `(<i 1 rc)` | the same | P3 reads `false` |
| MX1 | a `crossing-wraps` row `("nb-dents" "nb-sys-getdents64")` | `e298-reach` over a scratch `lib/` | R names `nb-dents`, param 1 to `getdents64` 217 |
| MX2 | a row `("nb-cgw" "nb-cgw-pass")`: the composite of `sys.chiral:2413`, its parameter passed down through `nb-cgw-scan` | the same | R names `nb-cgw` through two calls |
| MX3 | a row `("nb-reap" "nb-sys-wait4")` | the same | R names `nb-reap`, param 1 to `wait4` 61 |
| MX4 | a second key to `nb-sys-poll`, `("poll3" "nb-sys-poll")` | the same | R names `poll3`, poll 7 outside `nb-poll` |
| MX5 | `nb-sys-tcsets`' request constant (`sys.chiral:548`) at 21505, `TCGETS` | the same | R names `nb-tcsets`, `ioctl` 16 at a request outside the read-only set |
| MX6 | a row `("pool-write2" "nb-pool-write")` | the same | R names `pool-write2`, `ti-bput` through `nb-copy`: admission is by key |
| MK1 | the `poll` key restored (branch B: the leaf's row restored) | a compiler | S3 compiles and prints `000000 ^@`; R names `poll` |
| MN1 | `nb-sys-poll`'s count `(ti-prim 9 (op-div) 7 8)` replaced by `(ti-const 9 3)`, PRB-177's shape | a compiler | N1 exits 1 with no output (`p7-sentinel-3`: the kernel's `revents` lands in the sentinel's length word); N2 reads a nonzero `rc`, its line measured on the mutant at step 2 and pinned |
| MT1 | the timeout check dropped, the outer `ti-tcase` going straight to the call | a compiler | T1, T2, T3 and P2 read `rc=1 rev=1` / `ready S:in` |
| MT2 | the upper bound at 2147483648 | a compiler | T2 reads `rc=1 rev=1` |
| MT3 | the lower bound at -2 | a compiler | T1 reads `rc=1 rev=1` |
| MX7 | the row `("mmap" "nb-sys-mmap")` restored | `e298-reach` over a scratch `lib/` | R names `mmap`, param 0 to `mmap` 9 |
| MX8 | the row `("mprotect" "nb-sys-mprotect")` restored | the same | R names `mprotect`, param 0 to `mprotect` 10 |
| MX9 | `nb-sys-fcntl`'s `F_SETFD` constant `(ti-const 11 2)` at 16, `F_GETOWN_EX` | the same | R names `fcntl`, `fcntl` 72 argument 2 at a command outside the table |
| MF1 | `nb-sys-fcntl` back to today's body, the three parameters straight to the syscall | a compiler | X1 reads `0` with the literal's eight bytes NUL; X2 reads `0 0 0`; X4 reads its *today* line |
| MF2 | the fd's upper bound dropped, the `(op-lti) 6 0` arm going straight to the command test | a compiler | X2's second word reads `0` |
| MF3 | the fd's lower bound dropped | a compiler | X2's third word reads `0` |
| MK2 | the `mmap` key and `process.port`'s `mmap` extern restored (branch B: the leaf's row) | a compiler | M1 and M2 compile and end at SIGSEGV |
| MK3 | the `mprotect` key and extern restored | a compiler | M3 compiles and ends at SIGSEGV |
| MX10 | `nb-signal`'s `SIG_IGN` arm stores parameter 1, `(cons 5 (cons 2 (cons 1 nil)))` in place of register 10 | `e298-reach` over a scratch `lib/` | R names `signal`, param 1 stored to `rt_sigaction` 13 argument 1 |
| MG1 | `nb-signal` back to today's body, parameter 1 stored unchecked | a compiler | G1 reads `0 0 0`; G3 reads `0 0 set` and ends at rc 139 |

E1's mechanism is `E258`'s K5b, and its mutant is Phase 60's. F1's red, in branch B, is
`E262`'s mutants on the pin. X3 is a control and has no mutant: `F_SETFD`'s argument
crossing whole is the kernel's masking (design question 10), and no edit to the wrapper
that keeps both admitted commands changes X3's line. G2 is a control the same way: an edit
keeping both handler constants leaves it. The eleven compiler mutants are the
phase's wall-clock cost; step 0 records one compiler build's time beside Phase 61's
fourteen, and the judge-deadline
row, PRB-199 (`records/lenses/problems.md:2711`, concurrent suites), applies to each.

**The design's position sweeps, by row.** Shard 7 (design §5a): class 1 the kernel writing
past the cell, N1, N2, Q1 to Q4; class 2 a write into an immutable or shared cell, S1, S2,
S3, R; class 3 a declared type differing from the routine, F1 and `E262`; class 4 a forged
handle, F1 beside Phase 61's C row (`tools/test/samples/e259/c_forged_ctor.prog`); class 5
truncation at the crossing, T1 to T4, P2, W1; class 7 an error code as a value, P2; class 9
the effect row, E1. Classes 6 and 8 hold no seat here (design `:338`, `:340`). Shard 1
(design §5b): a size by wrapping arithmetic, `poll-fds`' two length guards, reached by no
row since a list of `2^56` entries cannot be built; a write or read past an end, N1; a
length taken from input, N1; a byte nobody wrote, N2 and T1's `rev=0`; truncation into a
byte, P1's fds 999999 and -1; a size pass and a fill that disagree, N1 and P1. The
quadratic fill that `bput-u8` paid (`poll.chiral:52-53`) leaves with the rewrite and no row
times it. Shard 7 at the raw-address seats (design §5c): class 1, X1, X4, M1, M3; class 2,
X1, M1, M2, M3, R; class 3, M2 and M3's own declarations, `E262` for the rest; class 4, X1,
X4, M1, M3, R, and at `signal`'s stored handler G1, G3 and R; class 5, X2; class 7, X2's `-22` and `-9` beside X3's kernel `-9`; class 8,
the cut, M1 and M2; class 9, kept at `=>`. Classes 6 and 10 hold no seat there.

- **Done when:** Phase 103 prints every row `ok` and every mutant on its predicted red set,
  Phases 7, 25, 58, 61 and 100 are green with the promoted binary, and every other phase
  reads its step 0 baseline.

## 5. Residue and links

- **Deliberately unbuilt:**
  - A program's own `nb-poll`, `read`, `read-key` or `Bbuf`: `E262` (F1 flips there in
    branch A).
  - The other caller-cell floor wrappers keep `Bytes`: held by the reach row R.
  - `poll2`'s wrapper: no routing key exists; the first design wiring it passes R and
    inherits the timeout check in `nb-sys-poll`.
  - The path seats' terminator: no roster row owns it (design `:338`); reported for one.
  - A kernel write that outlives the call: a limit, swept by the first design adding one.
  - The prior art for the reach rule's form (`sparse`'s `__user`, syzkaller's pointer
    directions): owed to an `FD` row, unpinned (§2). The address seats' prior art
    (syzkaller's per-command `fcntl`, OpenBSD's `mimmutable(2)`, WebAssembly's
    `memory.grow`, Java's `FileChannel.map`) is owed to the same row (design §2.5), and
    nix's `SigHandler` for the stored handler (§2).
  - `fcntl`'s pointer commands: no key. A later caller takes its own key with a sized
    `Bbuf` seat on Shape A (design question 10).
  - `lib/memory/arena.chiral`: no file imports it and it does not load (probe ar1); it
    calls the cut `mmap` and a `mremap` declared nowhere. Removing or repairing it touches
    the docs that cite it by line (`docs/elements/specs/E21-arena-SPEC.md`, E200's and
    E272's SPECs among them) and is outside this element. Reported.
  - The other fd seats (`close`, `read`, `write-fd` and the rest) read the fd as
    `unsigned int`, so a program word above `2^32` names another fd, as fc3 and fc4 show at
    `fcntl`: PRB-202 (`records/lenses/problems.md:2743`), owned by `enforcement/N70` and
    `E262`. This element bounds `fcntl`'s fd alone, and the bound is the one PRB-202's rule
    reaches at every fd seat: `[0, 2^31-1]`, the range the kernel issues an fd in, refused
    with `-9` before the call. A width rule that admitted the `unsigned int` range
    `[0, 2^32-1]` would pass `2^31` and above, which names no fd the kernel issued, so the
    later rule takes `fcntl`'s range and code or re-states this one; the two do not
    conflict while it is unbuilt. `signal`'s signal number is the same class at an `int`
    seat (`rt_sigaction`'s `sig`), left to PRB-202's owner.
- **The placement, settled.** `sock.port` imports `memory/buf`, as design §6 places it. A
  port names the types its seats take, and the façade's contract is that importing `ports`
  names the whole floor (`lib/ports/ports.chiral:11-12`); a caller of `nb-poll` needs
  `Bbuf`, `bbuf-new` and `bbuf-put` in scope already. Declaring `nb-poll` in a port the
  façade does not import would make one crossing the façade fails to name, the defect that
  line rules out, to save 32 names whose closure census finds one collision, in an
  untracked fixture whose lane renames a test-local `Buf`. Step 0's closure census is what
  holds the cost: every collision it finds is named, a tracked one renamed in step 1's
  commit.
- **The raw-address seats, settled.** `fcntl` (`lib/ports/fd.port:36`), `mmap` and
  `mprotect` (`lib/ports/process.port:16-17`) took a program's `I64` as the address the
  kernel acts on, and fc2 had `fcntl` write eight NUL bytes into an interned literal.
  `E298` takes the three seats by the revisit MD-20 of design §5 (questions 10 to 13):
  `nb-sys-fcntl` admits `F_GETFD` and `F_SETFD` alone at constant command registers and
  bounds the fd (step 1 item 8), the `mmap` and `mprotect` keys and externs are cut
  (items 4 and 9), and R admits `fcntl` 72 argument 2 by its clause alone (step 2). The
  rows are X1 to X4 and M1 to M3, the mutants MX7 to MX9, MF1 to MF3, MK2 and MK3.
  `signal` (`process.port:18`) stored a program's word as `sa_handler`, the address the
  kernel jumps to on delivery, and `sg4` ends at SIGSEGV (PRB-203,
  `records/lenses/problems.md:2752`). `nb-signal` stores 0 or 1 from its own constants and
  refuses every other word (step 1 item 10), and R's stored clause refuses a parameter
  stored into any cell that crosses at a pointer seat outside its table (step 2). The rows
  are G1 to G3, the mutants MX10 and MG1.
  `emitted-speed/X16`'s sharing rests on no crossing writing a shared value
  (`docs/arcs/parts/emitted-speed-X16.md:150-160`), and after this element no routing key
  hands the kernel a program's word as an address.
- **Follow-on:** `E262` (either order, one row moves), `E296` and `E297` after this element,
  `E84` and `E83` independent; `emitted-speed/X16`'s sharing waits on this and `E262`.
- **Related:** [[arcs/memory-discipline-arc]], [[banks/attack-position]],
  `docs/arcs/parts/memory-discipline-M16.md`, `docs/elements/specs/E262-one-table-every-compiler-known-SPEC.md`,
  `docs/elements/specs/E259-region-indexed-buffer-SPEC.md`,
  `docs/elements/specs/E265-transparent-one-field-type-single-SPEC.md`,
  [[working-discipline]].

## 6. SPEC audit, 2026-11-08

`pipeline-audit` at SPEC level, on the working tree at `d334e1e0`. **Verdict: BLOCKED** on
one author question, §5's raw-address seats. Not marked audited.

**What holds.** Check 1: every `lib/`, `prog/` and `tools/` line §2 cites was re-opened and
carries what §2 says (`sock.port:72-74`, `sys.chiral:308-312`, `:1586-1589`, `:372-374`,
`:1480-1484`, `crossing-wraps.chiral:23`, `fd.port:34`, `tty.port:25`, `poll.chiral:43-92`,
`command-loop.chiral:16`, `:168-172`, `supervisor.chiral:58-63`, `:120`,
`sys-linkage.chiral:98-99`, `compile-emit.chiral:379`, `sys.chiral:2938`,
`effect-row.sh:39`, `gate-region-buffer.chiral:331`, `apply-word.sh:147`,
`working-discipline.md:35-41`, `run-tests.sh:424`, the ioctl constants), and the 168
direct importers re-count to 168. Check 2: the namespace row and the reach row each opened
their target; the reach row did not hold (below). Check 3: step 1 is one commit under the
build rule at `C2 == C3`, step 2 one commit of new files outside the compiler's closure.
Check 4: every S, N, Q, T, P, W row has a measured *today* and a run mutant; the
three-import closure of `prog/e298-reach.prog` compiles and reads `110 38 44` for
`link-lib`, `prim2lib-table` and `crossing-wraps` at 317 MB peak (audit probe `ri.prog`).
Check 5: §5 names `E262`, `E261`, `E265`, `E84`, `E83`, `E296`, `E297`, each minted.

**The three questions put to this audit.**

1. *The reach rule.* Not sound as written or as measured. The 82-key reading came from
   the design's `census.py`, which counts a pointer only through `ti-bptr` and follows no
   call result, field or bind; the SPEC's own derivation ("a `ti-call`'s result from each
   derived argument") reddens `str-cat`, `bcat`, `brepeat`, `bover` and the three
   `*-grow` keys, since `nb-copy`'s result is its fresh destination. FIXed: step 2 states
   the rule with return summaries, positional pointer seats and a closed admitted table.
   Over the source that rule reaches the seats §2 lists, and three of them are a program
   word used as an address the kernel writes. That is the FLAG.
2. *The import.* The design's placement stands (§5, settled): the façade's contract is
   one floor, and a census taken by closure finds K4 alone. FIXed: §2 and step 0 state the
   census by closure; the file-level census missed a library module that declares a name
   and is imported beside the floor by some root.
3. *F1.* The pin stays and now predicts its want: branch A loads with the literal intact
   while `E265` is unbuilt, rewritten once `E265` is built; branch B `E262`'s refusal.

**FIXes made here.** §2's namespace row and step 0: the census by closure, K4 named, the
rename and re-pin if Phase 46 lands first. §2's reach row and step 2: the sound rule, the
admitted table, `reach machine` for `heap-allocated`, MX6. §2's phase row: LE45 at 104,
M17 at 101. §2's refusal of design §2.1's census claim. §4: R's *today* and *after*, F1's
prediction, PRB-199 cited by line as the judge-deadline row. Step 1 item 5: `bput-u32-le`, not
`pack-u32`. §5: the placement settled, the raw-address question opened.

**FLAG (author).** `fcntl`, `mmap` and `mprotect` take a program's `I64` as the address
the kernel acts on, and `fc2.prog` has `fcntl` write eight NUL bytes into an interned
literal. Does `E298` take these seats (a `revisit` of `memory-discipline/M16` §5), does a
new roster row own them with R pinning each as a named limit until it builds, or are they
the category C floor's accepted hazard, pinned permanently?

⚑ **The FLAG, answered 2026-11-08.** `E298` takes the seats: the revisit MD-20
(`records/memory-discipline.md`) amended design §5 with questions 10 to 13 from the
design's own obligation, and §1 to §5 carry them in place (§5, the raw-address seats,
settled). The SPEC stays `draft` and owes a SPEC-level re-audit before it is marked
audited.

**Prior art.** syzkaller's descriptions split `fcntl` per command, each with its own
argument type and direction, and the `sparse` checker's `__user` keeps a kernel pointer
apart from an integer; both unpinned, owed to the `FD` row §2 already owes. A query of
`records/findings.md` for `MAP_FIXED`, `F_GETOWN_EX` and `fcntl` finds `MAP_FIXED` once, in
a row on page protection (`:4954`), and no row on a program word at an address seat.

## 7. SPEC re-audit, 2026-11-09

`pipeline-audit` at SPEC level after the revisit MD-20 of design §5, on the working tree at
`2c415c22`. **Verdict: PASS.** Marked audited.

**Check 1, citation truth.** No `lib/` or `prog/` file changed between `d334e1e0` and
`2c415c22`, so §2's earlier lines hold. Re-opened for the amendment: `sys.chiral:211-217`
(`nb-sys-fcntl`, the `ti-sys` at `:216`), `:99-102`, `:113-116`, `:1197-1202` (the address a
`ti-const 0` at `:1198`), `:146`, `:857` (`op-eqi`), `:723-737`; `crossing-wraps.chiral:23`,
`:26-27`, `:45`, `:56`, the literal 44 rows at `:14-57`; `process.port:1`, `:16-18`,
`:32-35`; `ports.chiral:24`; `fd.port:36`; `term.chiral:185-193`;
`e121_fcntl.prog:41`, `:45`, which no script under `tools/test/` or `prog/` names;
`arena.chiral:30`, the tree's one `mmap` call; design `:93-97`, `:99-108`, `:261-275`,
`:298-324`, `:311`, `:314`, `:318-320`, `:338`, `:340`; `E262-…-SPEC.md:151-152`;
`problems.md:2452`, `:2674`, `:2701`, `:2711`, `:2734`, `:2743`, `:2752`, read on the working
tree, whose uncommitted hunk from another lane removes a duplicated PRB-199 (at `HEAD`
PRB-201 sits at `:2748`). FIXed: the phase row, which named M17 at 101 (`M17` now names 105,
`memory-discipline-M17.md:265`); the `E262` count row, whose quote is now 41.

**Check 2, code-forces honesty.** Every new target was opened. The `nb-sys-fcntl` body
issues each syscall with a command register its own `ti-const` defines (registers 8 and 11),
the form question 12 admits; the `-9` and `-22` arms reuse register 5 across siblings, as
`nb-pool-read` does (`sys.chiral:1263`). The design settled the three seats and the SPEC
carries them unchanged. The `signal` seat is this SPEC's own fork, taken from design §5c
class 4's rule, and reported as such in §1 and §2.

**Check 3, plan sizing.** Step 1 stays one commit of compiler source at `C2 == C3`, now with
item 10 (`nb-signal`, about 22 lines more) and `process.port:18`'s comment. Step 2 stays one
commit outside the compiler's closure.

**Check 4, gate soundness.** Every new row has a measured *today*: X1 to X4 and M1 to M3
from the revisit's probes (design §2.2), G1 to G3 from `sg1` and `sg4`
(`aud298b/p/`, at `2c415c22`, each under 60 MB and 1 s; `sg2` and `sg3` are G3's
handler-alone and `SIG_IGN` readings). Every mutant names its edit, its build and its red,
and each red lands on a row: MX7 to MX10 on R, MF1 to MF3 on X1, X2 and X4, MK2 and MK3 on
M1 to M3, MG1 on G1 and G3. R's *after* was measured on source: the rule's direct and
stored scripts over a scratch copy of `lib/lowering/tal/` carrying step 1 items 4, 8 and 10
read 79 keys, every direct reach inside the admitted table with `fcntl` through its clause,
and the stored reach `run-elf`, `raw-proc-spawn` and `sock-connect` alone, each admitted.
No compiler was built, so the *after* columns of X, M and G stand on the bodies' text until
step 1's candidate pins them.

**Check 5, residue.** §5 names `E262`, `E261`, `E265`, `E84`, `E83`, `E296`, `E297`, `E21`,
`E200`, `E272`, each minted; `enforcement/N70` is a roster row, specced as `E262`.

**The asks put to this audit.**

1. *The amendment.* Questions 10 to 13 and §5c are carried: the closed table at constant
   command registers, `-22` and `-9` before the call, the fd bound at `[0, 2^31-1]`; the
   two keys and externs cut with their comments; R's clause for `fcntl` 72 argument 2 and
   no entry for `mmap` 9 or `mprotect` 10; R at 79; rows X1 to X4, M1 to M3; mutants MX7 to
   MX9, MF1 to MF3, MK2, MK3. FIXed: branch B's "their pins" (neither row names a type) and
   its count, now that `E262`'s text reads 41.
2. *PRB-203.* Taken both ways: the handler closed by construction (step 1 item 10) and R
   extended to stored values (step 2), with G1 to G3, MX10 and MG1. The stored rule over
   today's source finds `signal` and three read-only seats, which its table admits by key.
3. *PRB-202.* Consistent: `fcntl`'s bound is the kernel's issue range with the kernel's
   code, which the general width rule must take at every fd seat (§5).
4. *The order with `E262`.* Either order holds. `E262`'s B0 now writes 41 cross rows and 82
   in all (`E262-…-SPEC.md:151-152`, and `:417`'s restatement), so whichever builds first
   cuts `mmap` and `mprotect`; their `process.port` externs then go uncalled until this
   element removes them, and an uncalled extern with no row loads (`N71`'s non-goal,
   `E262-…-SPEC.md:33`). `fcntl`'s and `signal`'s rows keep their port texts, since neither
   type changes. `E262`'s §"Against `E298`" cites this file by line (`:83`, `:94`, `:283`,
   `:302`) and those lines have moved; that is `E262`'s text to re-pin.

**Prior art.** nix's `SigHandler` closes the handler to four variants with no integer
route (read 2026-11-09, unpinned, owed to §2's `FD` row with the reach rule's and the address
seats' sources). A query of `records/findings.md` for `SigHandler` and `sa_handler` finds no
row; `rt_sigaction` appears only in FD rows on process groups (`:4011`, `:4023`).
