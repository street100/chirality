---
element: E360
slug: program-states-where-secrets-may
title: "**A program states where its secrets may live and who may watch it, and a sealed image is entered only through a launcher that checks its …"
design: arcs/parts/lowering-and-emit-LE58.md
status: blocked
updated: 2026-11-23
---

# E360 SPEC: **A program states where its secrets may live and who may watch it, and a sealed image is entered only through a launcher that checks its …

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/lowering-and-emit-LE58.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

## 1. Deliverable

- **After this runs:** a profile may state `(placement (secrets registers|memory)
  (observer sealed|open [(admit namespace-owner starting-party hibernation unannounced-power)]))`; the compile meets
  every profile's statement, defaults an unstated axis to the strongest value when the
  image holds a secret, and refuses an image whose composed facts fall short (`pg-mem`,
  `pg-unsealed`, `pg-relax`). A sealed image's entry is a generated `seal-entry` that runs
  `nb-seal` before the program's first instruction, and beside it the compiler emits, per
  install path, a set-group-id launcher that walks its fixed path on `O_PATH` descriptors,
  checks root's install, gives the image a fixed argv and an empty environment, and
  `execveat`s the descriptor it checked (`pg-launch-path`, `pg-launch`). Every seal and
  launcher failure exits with its own code and one line on fd 2. Phase 158 holds each
  check with a run mutant. A source with no profile and no label emits today's bytes. Under the canonical the seal also refuses a host that can hibernate and a host whose firmware memory-overwrite request is not in force with autodetect forbidden and locked, `(admit hibernation)` and `(admit unannounced-power)` skipping one each (§8).
- **Chosen shape:** Shape A with M2 (design §5, `lowering-and-emit-LE58.md:401-423`): a
  clause on the profile judged at emit over the closed image, and a registered seal
  routine run first by a generated entry wrapper. The entry path is `:790` ruled (f) with
  (g) (`records/author-calls.md:790`, `docs/decisions/decision-seal-entry-window.md` §8),
  with `:789` and `:792` settled (`decision-seal-user-namespace.md` §6,
  `decision-seal-pid-namespace.md` §5, §7). The obligations are PG1 to PG8 (design §5b,
  `:480-727`), PG5 (c) as `records/lowering-and-emit.md` LE-22 amended it, steps 3b and 3c as LE-52 added them (design §10). Not re-argued
  here.
- **What lands, by file** (paths at `HEAD`; after `E330` they sit under
  `lib/lowering/lower/` and the stems carry `E330`'s names):
  - `lib/lowering/tal/target-linux.manifest`: eleven rows, `seal-safe-crossings`,
    `seal-safe-rows`, `launch-rows` (step 1).
  - `lib/lowering/tal/sys.chiral`: the eleven fixed-argument crossings, `nb-seal`,
    `seal-lib`, `nb-launch`, `launch-lib` (steps 1 and 2).
  - `lib/lowering/compile-emit.chiral`: `emit-elf-p`, the `emit-elf-m` face,
    `seal-entry`, `pg-entry-offender`, `pg-relax-offender`, `emit-launcher`,
    `launch-entry`, `pg-launch-offender`, the census join and `pg-mem` (steps 2 to 4).
  - `lib/lowering/compile-all.chiral` (`ca-round`), `prog/compiler.prog` (the launcher
    blob), `bin/chirality` (`launcher` subcommand) (steps 2 and 3).
  - `lib/surface/parse.chiral`, `lib/typing/kernel.chiral` (`Profile`, `PlaceDecl`), the
    five `mk-profile` match sites, `lib/lowering/compile-front.chiral`
    (`placement-manifest`) (step 3).
  - `docs/definitions/lower.md`: the program grain's paragraph (steps 3 and 4).
  - Phase 158: `tools/test/placement.sh`, `prog/e360-seal-probe.prog`,
    `tools/test/samples/e360/` (fixtures, `observe.py`, seal and launcher mutant copies),
    one `run_phase 158` line, mutants declared in `tools/test/mutant.sh`.
- **Non-goals:**
  - The install step a user runs: `ownership-and-trust/O15` (open, unminted). The gate
    installs as root itself.
  - The block form of `nb-seal` and `nb-launch`: `lowering-and-emit/LE56` (designed,
    unminted).
  - A compiled program holding a secret: `crypto-primitives/K68` (open, unminted). Until it
    lands, `pg-mem` and the default run over hand-set labels in `E301`'s K19 pattern, and
    the seal engages by an explicit `(observer sealed)`.
  - `mem` content's custody under `memory`: `key-custody/KC89`. The kernel's register copy,
    the privileged and the full observer: `ownership-and-trust/O14`, `key-custody/KC62`,
    `key-custody/KC95` (design §5e rows 10, 11, 14).
  - The host power seam: seal step 5, the warden, the inhibitor and the `login1`
    requirement at its step 5e, `lowering-and-emit/LE98`'s element (designed, unminted).
    This SPEC carries the `unannounced-power` atom and its `seal-entry` constant, which
    step 5e reads (design §10e). Until that element is built a logind sleep suspends a
    sealed image with no notice, its secrets in powered RAM, a rung-1 limit (`LE98.md:393`).
    ⚑ *2026-11-23: this bullet read the hibernation window past the kernel's check as a
    named limit, option (a) built, pending `records/author-calls.md:803`. Ruled (b)
    2026-11-22 and widened by `LE98`'s question 9 (`LE98.md:518`): steps 3b and 3c, two
    `Admit` arms, four `nb-seal` flags and `seal-entry` constants, four exit codes and
    their rows land in steps 1 and 3 (§8; `records/lowering-and-emit.md` LE-52).*
  - The design's owed rows and bank audits (design §6 owed rows, §7). Session residue, §5.

## 2. What the code forces

Measured 2026-11-19 at `67bd95cb`. The working tree carries another lane's uncommitted
edits in `lib/lowering/tal/sys.chiral`, `target-linux.manifest`, `crossing-wraps.chiral`,
`lib/ports/fd.port`, `sock.port`, `tools/syscall-map/` and `tools/test/run-tests.sh`;
every line cited below is `git show HEAD:<path>`. No file under `lib/`, `prog/`, `bin/` or
the cited `tools/` changed from `67bd95cb` to `ae2b538a` (`git diff --stat`). Design cites
read the design at `ae2b538a`, after the LE-22 revisit.

### The prerequisites, measured

| prerequisite | E360 takes from it | state, measured | stops step |
|---|---|---|---|
| `E330`, chirality lower | the move of `lib/lowering/tal/` to `lib/lowering/lower/` and the stem renames every lowering target here reads | SPEC `audited` (`docs/elements/specs/E330-chirality-lower-defined-built-SPEC.md` frontmatter); ledger `design` (`docs/elements/ledger.md:583`); roster `specced` (`docs/arcs/lowering-and-emit-arc.md:692`). Its step 3 moves the files and counts 56 import lines in 40 files (`E330 SPEC:376-387`), and its step 5 renames the stems compile-front and compile-emit read (`:414`) | 1, 2, 3 |
| `E301`, rd-packed | the label map `emit-elf-m` builds from `nfns` (`E301 SPEC:67`, `:447`), the emit path `seal-entry` joins as hand TAL | SPEC `audited`; ledger `design` (`ledger.md:554`); roster `specced` (`docs/arcs/emitted-speed-arc.md:582`) | 3 |
| `E334`, a calling convention on the type | C5, the entry at `cv-own`; J2 and J3, a hand label is never `cv-known` and the entry row is refused at `cv-known` (`E334 SPEC:510-511`) | SPEC `audited`; ledger `design` (`ledger.md:587`); roster `specced` (`:695`) | 3 |
| `E336`, a secret stays in registers | `Rung` and `SecSig` (its step 1), `sec-census` (its step 7, `E336 SPEC:369-371`) | SPEC `audited`; ledger `design` (`ledger.md:589`); roster `specced` (`:696`); `tt-sec`, `rung-mem` and `sec-census` appear nowhere under `lib/` or `prog/` (grep at `67bd95cb`), and `NFn` has no `secret` field (`lib/typing/erased-nf.chiral:53`) | 4 |
| `crypto-primitives/K68` | a compiled label | roster `open`, `unminted` (`docs/arcs/crypto-primitives-arc.md:1346`) | 5 |
| `E257`, `E263`, `E266`, `E261` | `openat2`, `pidfd_open` and `fstat` crossings; `arity-offender`; `tail-areas` and `x64-self-calls`; H8 keyed on the crossing | built (`ledger.md:510`, `:516`, `:519`, `:514`) | none |
| `lowering-and-emit/LE56` | the block form | roster `designed`, `unminted` (`lowering-and-emit-arc.md:697`) | none: residue |
| `ownership-and-trust/O15`, `unknown-program/UP24` | the user's install; the battery's sealed gate | roster `open`, `unminted` (`docs/arcs/ownership-and-trust-arc.md:68`, `docs/arcs/unknown-program-arc.md:175`) | none: residue |

Step 0 lands now. Steps 1 to 5 stop until their rows land, and the table names which.
The design's Order is the same (`lowering-and-emit-LE58.md:1004-1010`).

### The targets

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| the clause whitelist and its parse (PG1) | `placement` beside `memory` and `total` (`parse.chiral:959-962`, `:1064-1092`) | `mf-known-clause` at `:959-962`; `mf-check-clauses` checks each head and `(total)`'s arity (`:964-985`); `mf-find-clause` returns the first clause with a head (`:989-1008`), so a second `(memory …)` is ignored today; `MfErr` is a closed sum (`:835-857`) read by `mf-msg` (`:859-879`) | **constrains.** Four `MfErr` arms and their `mf-msg` lines; a second `(placement …)` clause in one profile is refused `mf-placement-repeat` in `mf-check-clauses`, since `mf-find-clause` would read the first and drop the second |
| `Profile` and its match sites | one field across five sites | `(data Profile () (mk-profile name ports target memory total))` at `kernel.chiral:69-70`; matched at `kernel.chiral:273`, `port-gate.chiral:91`, `totality-check.chiral:134`, `compile-front.chiral:432`, built at `parse.chiral:1089`; no other `mk-profile` under `lib/`, `prog/` or `tools/` | agrees. `PlaceDecl`, `SecAx`, `ObsAx`, `Admit` sit beside `Profile` in `kernel.chiral` |
| the projection to emit (PG2) | "carried to emit as the ports are (`:491`)" | the ports ride `fr-ok` (`compile-front.chiral:457-458`, `:490-491`), matched by 7 sites outside the compiler (`prog/e185-apply-word.prog:120`, `e188-apply-spine.prog:62`, `e259-region-buffer.prog:145`, `e270-entry-probe.prog:28`, `optimizer-census.prog:210`, `tail-area-census.prog:162`, `tools/test/samples/e284/op-probe.prog:102`). `ca-round` holds the `Sig` beside the `FR` (`compile-all.chiral:33-38`) and passes `ports` to `emit-elf-m` at `:51` | **constrains.** `placement-manifest` is defined in compile-front beside `ports-manifest` and called in `ca-round` on `(sig-profiles sig)`; `FR` keeps five fields and the seven sites stay as they are |
| the emit entry | the requirement read at emit | `emit-elf-m nfns lits entry ports` (`compile-emit.chiral:450-493`), called by `compile-all.chiral:51` and by `prog/e263-n-ary-return.prog:114`, `prog/e266-tail-stack.prog:267`, `:281`, `:285`, `prog/tail-area-census.prog:167`; `emit-elf` is already a face of it (`:495-499`) | **constrains.** `emit-elf-p nfns lits entry ports place` is the entry; `emit-elf-m` becomes a face passing the empty meet, so its callers stay and the default still reads their census |
| the image the seal joins | "the stub is unchanged", and a source with no profile and no label emits today's bytes (design §5a, row C4) | `link-lib` is `wrap-*` plus all of `sys-lib` (`sys-linkage.chiral:111-112`), appended to every image (`compile-emit.chiral:453`); `sys-lib` lists 112 routines, `nb-sys-execve-t` and `nb-sys-fork-t` among them (`sys.chiral:3063-3104`). `buf-lib` is linked only when the object uses it (`with-buf-lib`, `compile-emit.chiral:443-446`) | **constrains.** `nb-seal` and its crossings sit in `seal-lib`, appended only under a sealed requirement, and `nb-launch` in `launch-lib`, appended only to a launcher image. Added to `sys-lib` they would grow every image and redden C4 |
| what "a crossing the image calls" is (PG5 (c)) | two lists, `seal-safe-crossings` keyed by H8's entry label and `seal-safe-rows` for hand code outside a crossing, judged by a `ti-callee` walk from the entry seeded with `x64-self-calls`, `h8-around` under `sealed` on every profile; the general `mmap` and `munmap` out of both (design `:514-555`) | a ti-sys is keyed by its enclosing function's name (`sys-check.chiral:43-46`, `:70-71`); the registry holds 53 rows (`target-linux.manifest:22-74`); the object reaches the outside through 46 crossings by their entries (`crossing-wraps.chiral:23-68`, `compile-emit.chiral:220-234`), some routed straight to a row (`mmap` to `nb-sys-mmap`, `:35`) and some to a hand routine that reaches several rows (`pool-create` to `nb-pool-create`, `:61`). `nb-pool-create` calls `nb-sys-mmap` with address 0, `PROT_READ\|PROT_WRITE` and `MAP_SHARED` fixed (`sys.chiral:1354-1358`); the `mmap` crossing passes all six arguments from the program (`process.port:16`, `sys.chiral:99-102`). A whole-image scan meets every row, since `sys-lib` is linked whole. `nb-pool-create` and `nb-pool-close` are the only callers of `nb-sys-mmap` and `nb-sys-munmap` under `lib/` and `prog/` (`sys.chiral:1358`, `:1454`; grep at `HEAD`) | **agrees.** The two lists sit in the manifest beside `linux-syscalls`. `seal-safe-crossings` names the crossings a sealed object may call (H8's key, `compile-emit.chiral:276`); `seal-safe-rows` names the rows hand code reached outside a crossing may hold. The judge walks `ti-callee` edges from the entry (`ir.chiral:57-77`; the TAL has no indirect call, `:21-39`) with `x64-self-calls` as seed edges (`mach.chiral:618`); at a crossing entry it checks the crossing and stops, the crossing's routine judged with it; a direct object call to a crossing's wrapper is refused, H8's `h8-around` (`compile-emit.chiral:304-306`) made profile-independent under `sealed`; any other function holding a ti-sys is checked against the row list. `mmap` stays out of the crossing list and rows 9 and 11 out of the row list: `MAP_FIXED` over the seal's secretmem page replaces it (probe m4 below) and `munmap` removes it (m4b, §6), either releasing the file and the hibernation inhibit (LXSECRETMEMC:117-119, `:261`). `pool-create` reaches row 9 only with fixed arguments and `pool-close` row 11 only on its own `Pool` cell's range, both inside their crossings, so the walk stops before either row; the seal maps through its own sibling, `nb-sys-mmap-shared-page` |
| today's crossings, classified (PG5 (c)) | "each of today's crossings is classified at SPEC into or out of `seal-safe-crossings`, `execve` and `execveat` against PG7" (design `:572-574`) | the 46 crossings at `crossing-wraps.chiral:23-68` | **classified.** In `seal-safe-crossings`: `put`, `print`, `trace`, `halt`, `exit`, `read`, `open-ro`, `close`, `run-elf`, `poll`, `nb-poll`, `read-key`, `mprotect`, the six terminal `ioctl` crossings and `nb-tiocsctty`, `open-rw`, `open-create`, `write-fd`, the nine socket crossings, `fd-close`, `fcntl`, `nb-setsid`, `nb-dup2`, `spawn-in-pty`, the four `pool-*`, `raw-proc-spawn`, `wait`, `signal`, `heap-allocated`. A fork leaves the child dumpable 0 with the secretmem mapping and the dropped group (p5, PG7), and an `execve` leaves no old page and no group (PG7); none of these sets dumpable, changes an id or attaches a tracer. Out: `mmap`, the row above. None unmaps or replaces a mapping it did not make, the class m4 opens: `pool-close` unmaps the base and size its linear `Pool` cell holds (`sys.chiral:1444-1455`), the only caller of `nb-sys-munmap`, and `mprotect` changes protection and unmaps nothing (audit leg m4b, §6). A crossing added later is out until a commit classifies it (design `:572-575`) |
| the rows hand code reaches | the seal, the substrate and the runtime helpers; a row in once no argument lets it undo the seal, so rows 9 and 11 out (design `:521-522`, `:530-534`, `:547-550`) | the seal reaches `nb-sys-open-ro`, `-read`, `-close`, `-ftruncate`, `-write`, `-exit-group`, `-pidfd-open`, `-fstat-ino` and its new rows, `nb-sys-mmap-shared-page` among them; the substrate reaches `nb-sys-mprotect` and `nb-arena-fail` (`compile-emit.chiral:230-234`); the crossings' own routines reach their rows | agrees. `seal-safe-rows` holds every row at `target-linux.manifest:22-74` except `nb-sys-execve`, `nb-sys-execveat`, `nb-sys-fork`, which only the classified spawning crossings reach and which are listed only through them, and `nb-sys-mmap` and `nb-sys-munmap` (`:27`, `:29`), which only `pool-create` and `pool-close` reach; plus the eleven new rows. A row no list names refuses by absence |
| the seal's crossings | eleven fixed-argument siblings, `nb-sys-mmap-shared-page` the eleventh (design `:555-572`) | `nb-sys-open-ro` fixes `O_RDONLY` (`sys.chiral:30-37`); the `ioctl` siblings share row 16 (`target-linux.manifest:30-35`); a crossing that returns a field allocates its buffer and reads it back, `nb-sys-fstat-ino` (`sys.chiral:697-721`); `nb-sys-exec-elf` writes argv and envp in its own frame (`:277-301`); `nb-pool-create` fixes address 0, `PROT_READ\|PROT_WRITE`, `MAP_SHARED` and offset 0 around its `nb-sys-mmap` call (`:1354-1358`) | agrees. The design's §2 descriptor row (`:128`) and PG5 (c) (`:557`) now cite `sys.chiral` at `HEAD` (LE-22) |
| the wrapper (PG5 (a)) | a `TIFn` at `cv-own`, arity one, tail-calling the entry | the stub calls the entry with the 4 arena cells set and exits with its result (`compile-emit.chiral:118-122`); `entry-gate` holds the entry to one domain (`compile-front.chiral:546-556`); `arity-offender`, `tail-areas` and the stub's reservation read the entry label (`compile-emit.chiral:454`, `:467`, `:479`, `:493`); under `E334` a hand label is `cv-own` (J2) and an entry row at `cv-known` is refused (J3) | agrees. Under `sealed`, `emit-elf-p` hands `seal-entry` to those three readers as the entry; `seal-entry` is a hand label, so `cv-own` holds with no row in `E334`'s table |
| the census (PG3, PG4) | `sec-census` over the placed defs | `E336` specs `sec-census : (List (Pair Str SecSig)) -> (List (Pair Str (Pair Bool Bool)))`, the def's name and two flags (`E336 SPEC:369-371`), over the map `emit-elf-m` builds from `nfns` (`:217-219`) | agrees; `pg-mem` names the def (design FIX 7) |
| executed fixtures holding a hand-set label | (silent) | `E336`'s one executed labelled row is ZE1, `tools/test/samples/e336/zero-exec.prog` (step 7, `E336 SPEC:351-355`, `:486`), "placed by the shipping allocator, checked, emitted", with no emit entry named; its step 9 probe, `signal-probe.prog`, holds no label (`:398-405`). `E336`'s probes build in `prog/zero-subject.chiral`'s pattern (`E336 SPEC:141`, `:402`), which assembles `native-lib ++ link-lib` itself (`prog/zero-subject.chiral:99-103`) and never reaches `emit-elf-m` | **constrains.** A labelled image emitted through `emit-elf-m` or `emit-elf-p` becomes sealed under the default and exits `seal-window` from the suite's readable build. Step 4 points each such fixture at `emit-elf-p` with an explicit `open`, the declaration a measuring instrument takes (design §5e rows 6 and 13); a fixture assembled in `zero-subject`'s pattern never meets the default and is left as it is |
| the launcher's input | "a chirality image emitted from one input, the sealed image's absolute install path" | the compiler binary reads one source from fd 0 and compiles `compile-main` (`prog/compiler.prog:9-18`); `bin/chirality` dispatches `compile`, `run`, `check`, `test` (`bin/chirality:217-220`) | **constrains.** A blob that is exactly one form `(launcher "<path>")` routes, in `prog/compiler.prog`, to `emit-launcher`; `bin/chirality launcher <abs-path> -o <out>` writes that blob. A source file is never that one form, since it compiles `compile-main` |
| exit codes (PG6, PG8 (b)) | one code per cause, distinct from the stub, the runtime, the arena and the launcher | the stub and `wrap-halt` exit 1 (`compile-emit.chiral:132-136`, `sys-linkage.chiral:72-78`); `nb-arena-fail` and `nb-sys-exec-elf` exit a negative errno, 123 to 255 in the low byte (`sys.chiral:118-122`, `:847`); a spawned child's failed exec exits 127 (`:2658`, `:2709`); a judge's host stop is 99 (`tools/test/judge.sh:62-68`); the shell takes 126 and 127. A program's own result is any code and is outside the rule (design PG6) | **constrains.** `seal-window` 80, `seal-provenance` 81, `seal-group` 82, `seal-dumpable` 83, `seal-userns` 84, `seal-userns-unread` 85, `seal-proc` 86, `seal-traced` 87, `seal-perf` 88, `seal-hibernate` 89, `launch-open` 90, `launch-provenance` 91, `launch-exec` 92. `seal-hibernate-host` 93, `seal-hibernate-unread` 94, `seal-power-mor` 95, `seal-power-mor-unread` 96 (§8), `seal-power-mor-autodetect` 97, `seal-power-mor-unlocked` 98 (§10). Step 0 re-runs the census over 80 to 98 |
| the gate's install | `root:G` 0710 and 2755 in a root-only chain, `G` outside every mapped range | measured below: `/tmp` is 1777, which PG8's walk refuses; `/`, `/var`, `/var/lib` are `root:root` 555, 755, 755 on virtiofs, which honours set-group-id and the mode bits for the guest; `/etc/subgid` holds `node:100000:65536`; gid 4242 is unassigned | **constrains.** The gate installs at `/mnt/chirality-e360/` on a tmpfs (`mode=0755,uid=0,gid=0`, set-id honoured) mounted over `/mnt` inside the phase's own mount and pid namespaces (`unshare --mount --propagation private --pid --fork --kill-child --mount-proc`). Any end of the run, a SIGKILL included, ends the pid namespace's init, the kernel kills every process in it (LXPIDNS7:49-51), the last reference to the mount namespace drops and its mounts go with it (LXNAMESPACEC:5551-5556), so no set-group-id file and no group-4242 file is ever written to a persistent filesystem (row I1). The gate writes no group entry: 4242 is a bare number. ⚑ The SPEC read "under a fresh `/var/lib/chirality-e360-<pid>/`, removed by an `EXIT` trap so a killed run leaves no set-group-id file on the persistent root"; measured 2026-11-19, `contain.sh -t` reaches the phase only as SIGKILL, so no trap runs and the launcher stays `root:4242` 2755 on disk (`records/lowering-and-emit.md` LE-30); `G` is 4242 once step 0 shows it absent from `/etc/group` and every subgid range, else the phase host-stops |
| the gate's starter | "the program and its observer at one unprivileged uid through `setpriv` with its groups cleared" | probe m1: `setpriv --reuid --regid --clear-groups --inh-caps=-all --bounding-set=-all IMAGE` executes a `root:4242` 0710 image the uid cannot reach, which enters at dumpable 1: `setpriv`'s own `execve` still holds root's effective capabilities, FD-208 P4 (`records/findings.md:6123`; `decision-seal-entry-window.md:50-54`), whose P3 started through `setpriv … sh -c IMAGE` for the same reason. Probe m2: through a capless intermediate, `setpriv … /bin/sh -c 'exec IMAGE'`, the 0710 image is refused `EACCES`, a `root` 0711 image enters at 0, a 0755 image at 1, the 2755 launcher at egid 4242 and dumpable 0; FD-211's probes start the same way (`records/findings.md:6201`) | **constrains.** Every executed row starts its subject through the capless intermediate. Started straight from `setpriv`, X8, X9 and V1 read the wrong dumpable and pass the mode check |
| observers that attach | `PTRACE_ATTACH`, `PTRACE_SEIZE`, a `PTRACE_TRACEME` tracer (`step-count.py`) | no gate in `tools/test/` attaches, runs `setpriv` or `unshare`, or calls `python3` beyond a comment (`check-cli.sh:4`); `strace`, `gdb` and `perf` are absent from the VM; `tools/bench/step-count.py` traces through a ctypes `ptrace` binding (`:62-68`), and the design names it as X4's tracer | **constrains.** `tools/test/samples/e360/observe.py` carries the attach, seize and `process_vm_readv` legs on `step-count.py`'s binding; X4 and X10 run `step-count.py` itself. A host without `python3` host-stops the rows that need it |
| host facilities | memfd_secret, `PIDFD_GET_USER_NAMESPACE`, root | kernel 6.12.109, `suid_dumpable` 0, `perf_event_paranoid` 2, no Yama, `RLIMIT_MEMLOCK` 8192 KiB (probe m3); p7 and p13 measured both calls (design §2) | agrees. The phase host-stops (`tools/test/judge.sh:27-30`) when not root, below 6.11, or without `memfd_secret`, so a row never reads green on a host that cannot run it |
| the phase number | first free, `records/author-calls.md:73` | `run_phase` lines reach 147 (`tools/test/run-tests.sh:437` at `HEAD`); SPEC claims run to 157 (156 `E359`, 157 `E198`); no SPEC, design or queue line names 158 | **Phase 158.** Step 0 re-checks |
| names | `nb-seal`, `seal-entry`, `nb-launch`, `launch-entry` | no label by these names under `lib/` or `prog/`; "seal" already names `E258`'s form (`lib/lowering/upper/seal-erase.chiral:174`, `lib/module/loader.chiral:485-509`), a different word with no shared label | agrees |

- **Constraints carried into §3:** a second `(placement …)` clause refused (step 3); the meet
  computed in `ca-round` and `FR` unchanged (step 3); `emit-elf-p` with `emit-elf-m` as a
  face (step 3); `seal-lib` and `launch-lib` linked on use (steps 1 to 3); the set as two
  lists judged by a walk from the entry, the general `mmap` and `munmap` out, PG6 step 4
  through `nb-sys-mmap-shared-page` (steps 1 and 3); the launcher's input
  as a one-form blob (step 2); the exit codes 80 to 98 (steps 1 and 2); labelled executed
  fixtures pointed at `open` (step 4); the gate's install on a tmpfs over `/mnt` in its own mount and pid namespaces (row I1), its starter
  through a capless shell, its attach legs in `observe.py` (step 1 onward).
- **Refusals: none.** The first audit carried one (§6): PG5 (c) read the set as one list
  of registry rows and PG6 step 4 called the general `nb-sys-mmap`, which m4 made
  unbuildable. The LE-22 revisit (`records/lowering-and-emit.md` LE-22, `ae2b538a`)
  amended PG5 (c) to the two lists and the walk above (design `:514-536`), kept rows 9
  and 11 out with the pools classified in (`:542-555`), mapped step 4 through
  `nb-sys-mmap-shared-page` (`:570-572`, `:642-650`), added the self-undo row's `mmap`
  and `munmap` (`:765`), §5d's `pg-relax` line (`:790`) and gate row C8 (`:945-948`), and
  re-took the `sys.chiral` cites. This SPEC builds that text.

### Probes this run

Run 2026-11-19 as root under `tools/contain/contain.sh -m 256 -t 60`, kernel 6.12.109,
subjects at uid 65534. Sources archived at `records/probes/session-5ac3cc62-e360-sgid.tar.xz`
(`sgid/`). The SPEC audit re-ran m1, m2 and m4 and added m4b (§6), archived at
`records/probes/session-5ac3cc62-e360-audit-m4b.tar.xz`.

- **m1.** A static C image copied as `root:4242` 0710, `root:root` 0711 and 0755, and as
  the launcher at `root:4242` 2755, under `/var/lib`, `/workspace` and a fresh tmpfs, each
  run as `setpriv --reuid=65534 --regid=65534 --clear-groups --inh-caps=-all
  --bounding-set=-all IMAGE`: the 0710 and 0711 images ran and read dumpable 1 on all
  three; the launcher read `egid=4242 dumpable=0`.
- **m2.** The same under `/var/lib`, started as `setpriv … /bin/sh -c 'exec IMAGE'`: 0710
  refused `Permission denied` (rc 126); 0711 `dumpable=0`; 0755 `dumpable=1`; launcher
  `rgid=65534 egid=4242 sgid=4242 dumpable=0`.
- **m3.** The host: the figures in the table above; `setpriv`, `unshare`, `nsenter`,
  `python3` present; `strace`, `gdb`, `perf`, `capsh` absent; the root filesystem virtiofs.
- **m4.** `memfd_secret(0)`, `ftruncate` to 4096, `mmap` shared, `close`: `/proc/self/maps`
  holds one `secretmem` line; `mmap(p, 4096, …, MAP_PRIVATE|MAP_ANONYMOUS|MAP_FIXED, -1, 0)`
  replaced it and the maps hold none.

### Prior art

- **The seal's forks** are the design's, with their pins: OpenSSH's
  `platform_disable_tracing` and its set-group-id note, dbus's group-gated helper,
  Chromium's set-user-id helper with a code per failed stage (CRSUIDSB:337-338, `:490`),
  OpenSSH's `safe_path`, `memfd_secret`'s hibernation inhibit (FD-207, FD-208, FD-211,
  FD-215; design §2, Prior art). This SPEC adds no fork there.
- **A capless start.** FD-208's P4 measured a capable launcher's `execve` entering an
  unreadable image at dumpable 1, and FD-211's G-series started through `setpriv … sh -c
  'exec TARGET'` (`records/findings.md:6201`); m1 and m2 reproduce both here.
- **A syscall allowed only under fixed arguments.** OpenSSH's seccomp sandbox admits
  `mmap` and `mprotect` only under argument masks (`sandbox-seccomp-filter.c`), the
  published form of judging `mmap` by its arguments. ⚑ Pinned 2026-11-19, FD-226: it
  is no precedent for the sibling's content, since it admits `MAP_FIXED` and refuses
  `MAP_SHARED` (OSSHSBSECCOMP:195), so its mask would refuse step 4 and admit m4.
- **Linking on use** is the tree's own: `with-buf-lib` (`compile-emit.chiral:443-446`).
- **Queries that matched nothing.** `records/findings.md` grepped 2026-11-19 for
  `MAP_FIXED`, `SC_ALLOW`, `sandbox-seccomp`, `argument mask`: none.

## 3. Change plan (ordered, commit-sized)

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same blob until
> two consecutive agree, a non-empty check before every `cmp`, a stop at `C4`. A
> comment-only edit counts. One lib-touching build is in flight at a time; each builds in a
> worktree of `HEAD` so another lane's uncommitted hunks never enter a blob, and re-runs on
> `HEAD` before landing.

Every step from 1 on opens with the same check: each row its §2 line names reads built in
the ledger or roster, and the step quotes those states in its commit message, or stops.
No step changes the bytes of an image built from a source with no profile and no label,
so each step's first agreement is `C1 == C2` and row C4 holds at every step from 1.

### Step 0: re-checks, no commit

- **Target:** the tree at the step's `HEAD`.
- **Change:** none. Measure and record in step 1's commit message: Phase 158 still free
  (`run_phase` lines, SPEC claims, the queue); the prerequisite states of §2; that no other
  lane's uncommitted hunk sits in a file step 1 edits; the exit-code census, every constant
  reaching `nb-sys-exit-group`, `nb-arena-fail` or a `ti-sys … 231` under `lib/`, read
  against 80 to 98; gid 4242 absent from `/etc/group` and every `/etc/subgid` range; `/mnt` a directory, and the private mount and pid namespaces and the tmpfs makeable; one
  mutant compiler build's time and peak under `contain.sh`, since steps 1 to 4 declare
  about eighteen (the `E308` precedent, `docs/elements/specs/E308-closed-integer-arithmetic-type-folds-SPEC.md:293-296`).
- **Size:** S.

### Step 1: the registry rows, the seal's crossings and `nb-seal` (stops on `E330`)

- **Target:** `target-linux.manifest`; `sys.chiral`; `prog/e360-seal-probe.prog` (new);
  `tools/test/placement.sh` (new), `tools/test/samples/e360/`, `tools/test/run-tests.sh`
  (one line), `tools/test/mutant.sh`; `docs/definitions/syscall-map.md` regenerated by
  `tools/syscall-map/syscall-map.py --md` once the lane editing it has landed.
- **Change:**
  - Eleven rows: `nb-sys-get-dumpable` 157 (`PR_GET_DUMPABLE`), `nb-sys-set-undumpable` 157
    (`PR_SET_DUMPABLE`, 0), `nb-sys-open-self-exe` 257 (`AT_FDCWD`, `/proc/self/exe`,
    `O_PATH|O_CLOEXEC`), `nb-sys-fstat-own` 5 (returns its 144-byte `struct stat` cell,
    or a negative errno; the caller reads `st_mode`, `st_uid`, `st_gid` at offsets 24,
    28, 32 as 32-bit fields), `nb-sys-getresgid` 120 (its three `gid_t *` arguments point
    at offsets 0, 8 and 16 of a zeroed 24-byte cell, so each 32-bit gid lands in the low
    half of a zeroed word that `nb-cell-i64` reads whole; returns the cell),
    `nb-sys-drop-group` 119 (arity 0: the real gid through `nb-sys-getresgid`, passed as
    all three), `nb-sys-getpid` 39, `nb-sys-pidfd-userns` 16 (`PIDFD_GET_USER_NAMESPACE`,
    LXPIDFDH:29), `nb-sys-memfd-secret` 447 (flags 0), `nb-sys-openat2-path` 437
    (`O_PATH|O_NOFOLLOW|O_CLOEXEC`, `RESOLVE_NO_SYMLINKS|RESOLVE_NO_MAGICLINKS`),
    `nb-sys-mmap-shared-page` 9 (arity 1, the descriptor: address 0, one page,
    `PROT_READ|PROT_WRITE`, `MAP_SHARED`, offset 0 as constants in the routine, so no
    caller hands the kernel `MAP_FIXED` or an address; design `:570-572`). Each
    crossing on `nb-sys-fstat-ino`'s form (`sys.chiral:697-721`). No id is packed into a
    narrower field, since a truncated uid could read as 0; a 32-bit cell read beside
    `nb-cell-i64` is added if the step finds none.
  - `seal-safe-crossings`, `seal-safe-rows` and `launch-rows` (`nb-sys-openat2-path`,
    `nb-sys-fstat-own`, `nb-sys-getresgid`, `nb-sys-close`, `nb-sys-execveat`,
    `nb-sys-write`, `nb-sys-exit-group`) as `(List Str)` beside `linux-syscalls`, holding
    names only, with §2's classification as one comment line per entry; rows 9 and 11
    in neither seal list.
  - `nb-seal` (4 parameters, the admission flags), PG6 steps 0, 0b, 0c, 1, 1b, 2, 3, 3b, 3c, 4 in
    that order (design `:580-663`, §10a; §8 here), each failure writing one line naming its step to fd 2
    and exiting with §2's code, never falling through. Step 0b's predicate: regular file,
    uid 0, `mode & 07777 == 0710`, gid equal to the effective gid and different from the
    real gid. Step 4 maps through `nb-sys-mmap-shared-page` and never calls
    `nb-sys-mmap`.
  - `seal-lib`, the list of `nb-seal` and the ten seal crossings, defined in `sys.chiral`
    and not in `sys-lib`. Nothing links it yet, so no image changes.
- **Phase 158 rows landing here,** on the probe: the probe emits images composed as
  `emit-elf-m` composes them, `seal-lib` appended, `ck-tiprog` run over each (the
  `prog/e266-tail-stack.prog:212` precedent), entry `probe-main` calling `nb-seal` with
  fixed flags, then writing `SEALED` and sleeping on `nb-sys-nanosleep`. Rows X1, X2, X3,
  X4, X5, X6, X7, X8 (its `starting-party` half), X9, X11 and X13 on the probe (§4), and
  R1, the code census, and I1, the killed install (§4). H1 to H5, M1, M2 and R2 (§8) on the probe, under the front end's forged readouts.
- **Mutants:** one per seal step, each a copy of `nb-seal` under `samples/e360/` with
  that step removed, linked by the probe in place of `seal-lib`'s (no compiler rebuild),
  each reddening its row; R1's, a copy reusing 80 for two causes; I1's two, copies of the front end's install function under `samples/e360/`, IM1 with the `mount` dropped and IM2 with `--pid --fork --kill-child` dropped, each reddening I1. The readout mutants of design §10g, each a copy of `nb-seal` (§8).
- **Size:** L. Rows and lists 50; eleven crossings 165 (`E257`'s at 15 each); `nb-seal` 470 (steps 3b and 3c 110, §8);
  the probe 120; the front end's rows, host checks and the namespaced install with I1 200, the forged readouts and the H, M and R2 rows 160; `observe.py` 60; mutant copies
  80.
- **Build rule:** applies. Registry data and an unlinked list: `C1 == C2`; Phases 4, 5 and
  25 green.

### Step 2: the launcher (stops on step 1, `E330`)

- **Target:** `sys.chiral` (`nb-launch`, `launch-lib`); `compile-emit.chiral`
  (`emit-launcher`, `launch-entry`, `pg-launch-offender`); `prog/compiler.prog`;
  `bin/chirality`; Phase 158's files.
- **Change:**
  - `nb-launch` (1 parameter, the path cell), PG8 (b): `openat2` of `/` through
    `nb-sys-openat2-path`, then each component relative to the held directory; each held
    directory `fstat`ed and refused unless uid 0 with neither `S_IWGRP` nor `S_IWOTH`; the
    image opened the same way and refused unless regular, uid 0, `mode & 07777 == 0710`,
    gid equal to the effective gid from `nb-sys-getresgid`; then `nb-sys-execveat` on that
    descriptor with `AT_EMPTY_PATH`, argv `[path, NULL]` and envp `[NULL]` built in its
    frame (`nb-sys-exec-elf`'s pattern, `sys.chiral:277-301`). Exits `launch-open` 90,
    `launch-provenance` 91, `launch-exec` 92, one fd-2 line each.
  - `emit-launcher path`: refuses `pg-launch-path` unless `path` starts with `/`, has no
    empty, `.` or `..` component and no NUL; builds `launch-entry` (call `nb-launch` on
    the path literal, return its result) and the image `native-lib ++ launch-lib ++
    [launch-entry]`; runs H7 (`ck-tiprog`); runs `pg-launch-offender`, which refuses an
    image whose entry label is not `launch-entry`, whose `launch-entry` code is other than
    that call on that literal, or whose walk from `launch-entry` reaches a row outside
    `launch-rows`; assembles with the unchanged stub.
  - `prog/compiler.prog`: a stdin blob that parses as exactly one `(launcher "<path>")`
    form goes to `emit-launcher`; any other blob compiles as today.
  - `bin/chirality launcher <abs-path> -o <out>`: writes that blob and runs the compiler.
- **Phase 158 rows landing here:** C6, C7, X10, X12, X14, X15, V1 to V5, with the probe's
  canonical image (flags 0, 0, 0, 0) as the installed image; X8's first half and X9 move to run
  through and beside the launcher.
- **Mutants:** C6 and C7 as compiler mutants (`pg-launch-path` removed; the emitter
  calling `nb-sys-execve` by path, with `pg-launch-offender` intact to refuse it); each
  `nb-launch` check removed in a copy linked by a launcher probe, reddening V1, V2, V4,
  V5 and X10; a copy passing its caller's `argv` and `envp` through, reddening X14.
- **Size:** M. `nb-launch` 80; emit and judge 60; dispatch and CLI 30; the gate 150.
- **Build rule:** applies. A new emit path no unprofiled source reaches: `C1 == C2`.

### Step 3: the clause, the meet and the sealed entry (stops on step 2, `E330`, `E301`, `E334`)

- **Target:** `parse.chiral`; `kernel.chiral`; `port-gate.chiral:91`,
  `totality-check.chiral:134`, `compile-front.chiral:432`, `kernel.chiral:273`;
  `compile-front.chiral` (`placement-manifest`); `compile-all.chiral` (`ca-round`);
  `compile-emit.chiral`; `docs/definitions/lower.md`; Phase 158's files.
- **Change:**
  - PG1 (design §5a): `placement` in `mf-known-clause`; `mf-placement-of` on
    `mf-memory-of`'s form; four `MfErr` arms, `mf-placement-shape`, `-axis`, `-value`,
    `-repeat`, the last also for a second `(placement …)` clause; `Profile` gains
    `(placement PlaceDecl)` with `PlaceDecl`, `SecAx`, `ObsAx`, `Admit` as the design
    types them (`:441-445`); the five sites take the field.
  - PG2: `placement-manifest : (List Profile) -> PlaceDecl`, per axis the strongest stated
    value, admissions intersected between `sealed` values, `(place-decl none none)` for
    no profile; `ca-round` passes `(placement-manifest (sig-profiles sig))` to
    `emit-elf-p`.
  - PG5: `emit-elf-p nfns lits entry ports place`; `emit-elf-m` passes
    `(place-decl none none)`. Under a sealed meet (stated, or defaulted at step 4) it
    appends `seal-lib` and `seal-entry` (arity 1: four constants from the meet's
    admissions, `ti-call` to `nb-seal`, `ti-call` to the entry on its parameter, `ti-ret`
    of that result) and hands `seal-entry` to `arity-offender`, `tail-areas` and the
    stub. Then `pg-entry-offender` (PG5 (b)), reading the meet independently of the
    builder, and `pg-relax-offender` (PG5 (c)), the walk of §2 over both lists, naming
    the crossing, or the row and its number, and the function that reaches it; under a
    sealed meet it also runs H8's wrapper test (`h8-around`) whether or not a profile
    names ports. Under `(observer open)`, or no requirement, the image is built as today.
  - `lower.md`: the program grain's paragraph, the clause, the meet, PG5, PG6 and PG8,
    the rung-1 limits of design §5c, cited to the design.
- **Phase 158 rows landing here:** P1 to P6, C2, C3, C4, C5, C8, and X1 to X8, X11, X13 run
  again on compiled programs through the compiler (the probe's runs stay as the mutant
  legs' base).
- **Mutants:** compiler mutants in `mutant.sh`: `placement` dropped from
  `mf-known-clause` (P1, P2); each `mf-placement-*` refusal removed (P3 to P6); the meet
  taking the union of admissions (C5); `pg-entry-offender` removed
  with the emitter skipping the wrapper (C2); `pg-relax-offender` removed (C3, C8a, C8c,
  C8d); the walk not stopping at a crossing's entry, so `nb-pool-create`'s row 9 is
  judged against `seal-safe-rows` (C8b); the row-list check dropped from the walk (C8c);
  `h8-around` gated on a declared profile again (C8d); `seal-lib` linked whole (C4).
- **Size:** L. Clause 80, `Profile` and sites 10, meet 40, seam, wrapper and judges 120,
  `lower.md` 15; the gate 200.
- **Build rule:** applies. Every unprofiled source emits as before: `C1 == C2`; Phases 4,
  5, 98, 129 (`E334`'s) and 131 green.

### Step 4: the census, `pg-mem` and the default (stops on step 3, `E336` steps 1 and 7)

- **Target:** `compile-emit.chiral` (`emit-elf-p`); the executed fixtures holding a
  hand-set label that emit through `emit-elf-m` or `emit-elf-p`, found by a grep at the
  step's `HEAD` for an `NFn` with a non-empty `secret` field emitted that way and run
  (`zero-exec.prog` is read first; §2's row), each named in the commit; `lower.md`.
- **Change:** PG3: `sec-census` over the label map `emit-elf-p` already builds, giving
  `secret` (any def's L non-empty) and `mem` (the first def carrying `rung-mem`). The
  meet's unstated axes default from `secret` (design `:463-472`). PG4: under
  `registers`, a non-empty `mem` refuses `pg-mem` naming the def. Each fixture above
  passes an explicit `(place-decl none (some ob-open))`, or `memory` where it holds a
  `rung-mem` label.
- **Phase 158 rows landing here:** C1's three cases, over hand-set labels in `E301`'s K19
  pattern, and C1d: a hand-labelled image with no profile is built sealed (its entry is
  `seal-entry`) and exits `seal-window` from a readable install.
- **Mutants:** `pg-mem` removed (C1a, C1b); the default ignoring `secret` (C1d).
- **Size:** S. 40 compiler lines, 20 in fixtures; the gate 60.
- **Build rule:** applies. No unlabelled image moves: `C1 == C2`; Phase 131 green with its
  fixtures under `open`.

### Step 5: the end-to-end row (stops on step 4, `crypto-primitives/K68`)

- **Target:** Phase 158.
- **Change:** C9: a source whose def carries `K68`'s label, with no profile, compiles to a
  sealed image, and under `(secrets registers)` with a `mem` label is refused `pg-mem`.
- **Size:** S, 20 lines.
- **Build rule:** gate only.

## 4. Conformance gate

- **Named phase:** Phase 158, `run_phase 158 "a program states where its secrets may live
  and who may watch it; a sealed image enters only through its launcher (E360)"
  placement.sh`. Its front end runs as root, runs every row inside its own mount and pid namespaces (`unshare --mount --propagation private --pid --fork --kill-child --mount-proc`), installs on a tmpfs (`mode=0755,uid=0,gid=0`) mounted over `/mnt`, under `/mnt/chirality-e360/`
  (`root:root` 0755, the image `root:4242` 0710, the launcher `root:4242` 2755, each staged and renamed into place; no `chgrp 4242` and no set-id `chmod` touches another filesystem), starts
  every subject and every same-uid observer at uid 65534 through `setpriv
  --reuid=65534 --regid=65534 --clear-groups --inh-caps=-all --bounding-set=-all
  /bin/sh -c 'exec …'`, and host-stops (exit 99, `HOST: not run for a host reason: …`)
  when not root in the initial user namespace (a root inside a user namespace, as `tools/contain/remote.sh` gives on shredtower, `remote.sh:29-30`, would read every canonical row as `seal-userns` and cannot map 4242), below 6.11, without `memfd_secret`, without `python3`, or with 4242 in
  `/etc/group` or a subgid range, without `/mnt` as a directory, or where the namespaces or the tmpfs cannot be made. Its `EXIT` trap removes only the scratch directory under `/tmp`, which holds no set-id file and no group-4242 file, so a kill that skips the trap leaves what any phase's kill leaves. Every row's mount namespace carries passing host readouts unless the row names others: a tmpfs over `/sys/power` holding only `state`, and a tmpfs over `/sys/firmware/efi/efivars` holding `MemoryOverwriteRequestControl-e20939be-32d4-41be-a150-897f85d49829` at `07 00 00 00 11` and `MemoryOverwriteRequestControlLock-bb983ccf-151d-40e1-a07b-4a17be168292` at `07 00 00 00 01` (design §10g; §8, §10).
- **Baseline:** Phase 158 absent. No `placement` clause parses (`parse.chiral:959-962`
  refuses it `mf-clause-unknown`); no image seals; no launcher exists.
- **Rows** (design §6, `:921-990`, carried with the constraints of §2; C9 is this SPEC's):
  - **P1 to P6**, the clause in `profile-target.sh`'s pattern: both axes, one, either
    order, one to four admissions accepted (P1, P2); `mf-placement-shape` (with `admit`
    under `open`), `-axis`, `-value`, `-repeat` (with a second clause) refused, each by
    its own message (P3 to P6).
  - **C1** (a) a hand-set `rung-mem` label refused `pg-mem` under the default, (b) under
    `(secrets registers)`, (c) admitted under `(secrets memory)`; (d) the default seals a
    labelled image. **C2** the emitter mutated to skip the wrapper, refused
    `pg-unsealed`. **C3** a fixture registry and crossing table carrying a `setuid`
    row and its crossing, outside both seal lists, called under `(observer sealed)`,
    refused `pg-relax` naming it. **C4** a source with no profile and no label, its
    image `cmp`-equal (after a non-empty check) to the step's base compiler's. **C5** two
    profiles admitting `namespace-owner` and `starting-party` respectively build an image
    that, installed readable and run directly, exits `seal-window` 80, and two admitting `hibernation` and `unannounced-power`, installed as the canonical image and run through the launcher so steps 0 to 3 pass, exit `seal-hibernate-host` 93 on H1's host. **C6** a path with
    `..` refused `pg-launch-path`. **C7** the launcher emitter mutated to call
    `nb-sys-execve` by path, refused `pg-launch`. **C8** under `(observer sealed)`: (a) a
    source calling the `mmap` crossing refused `pg-relax` naming `mmap`, and the same
    source under `(observer open)` compiles; (b) the same source calling `pool-create`
    and `pool-close` instead compiles; (c) on the step 1 probe, an image whose entry
    reaches a fixture hand function outside any crossing that calls `nb-sys-munmap`,
    refused by `pg-relax-offender` naming the row, 11 and the function; (d) on the probe,
    an object function calling `nb-sys-mmap`'s wrapper label around its entry with no
    profile, refused by `h8-around` (design `:945-948`; (d) is this SPEC's, the check
    PG5 (c) adds with no row of its own). **C9** at step 5.
  - **X1 to X15**, on the canonical build through the launcher unless named: X1 attach
    refused (`observe.py attach`); X2 `/proc/<pid>/mem` and `/proc/<pid>/syscall` refused
    at the observer's uid; X3 `kill -QUIT` under `ulimit -c unlimited` in a uid-owned
    directory leaves no `core`, the `open` build leaves one; X4 the `(admit
    starting-party)` build from a readable install under `step-count.py`'s tracer exits
    87 with its line; X5 `/proc/<pid>/maps` holds `secretmem`, in a forked child too; X6
    `perf_event_paranoid` bind-mounted to 0 in a private mount namespace exits 88; X7
    `/proc` covered by a tmpfs there exits 86; X8 the canonical build at 0755 run directly
    exits 80, and the `(admit starting-party)` build runs with X1 holding; X9 the canonical
    build at `root:root` 0711 run directly enters at 0 and exits 81; X10 the launcher under
    a `PTRACE_TRACEME` tracer exits 92 with the image never run, the tracer in the same and
    in an ancestor pid namespace; X11 the `(admit starting-party)` build in `unshare -U`
    exits 84, and with both admissions runs; X12 the launcher in `unshare -U -r` exits 92;
    X13 after the seal the `Gid:` line reads 65534 four times, dumpable 0, attach refused;
    X14 the launcher run with `LD_PRELOAD`, `PATH` and a long argv leaves the image an
    empty `environ` and a `cmdline` of the fixed path, read as root; X15 the launcher under
    `setpriv --no-new-privs` exits 92.
  - **V1 to V5**, provenance: V1 a uid-owned 0111 image in the launcher's place refused 91,
    and run directly exits 81; V2 a root image in a uid-owned directory refused 91; V3 the
    root image in the root-only chain runs; V4 the image at 0770 refused 91; V5 the
    launcher's directory owned by the uid refused, and again with the uid's file renamed
    over the path.
  - **I1**, a killed install leaves nothing: in the front end's own namespace, before the
    rows, a holder runs the rows' install function under the same `unshare` line, installs
    the canonical image and the launcher, starts the launcher's subject at uid 65534 so a
    live process holds the namespaces, writes `READY` on a pipe and sleeps; the front end
    reads `READY`, sends SIGKILL to the holder's `unshare`, waits for it, then reads that
    `/mnt`'s listing equals the one taken before the start, `/proc/self/mountinfo` holds
    no line at `/mnt` it did not hold before, no live process's `/proc/<pid>/exe` is the
    installed launcher, and no file under `/mnt` or the holder's scratch directory has a
    set-id bit or group 4242. IM1 (the `mount` dropped, so the install lands on the
    persistent `/mnt`) and IM2 (`--pid --fork --kill-child` dropped, so the subject
    survives the holder and keeps the mount namespace and its tmpfs) each redden I1; after
    a mutant the front end kills any survivor by pid and removes the two installed files
    and their directory by name.
  - **H1 to H5, M1 to M4, R2**, the host readouts, each with its mutant: §8, §10. **R1**, the code census: the nineteen codes are distinct, lie in 80 to 98, and no
    other constant reaching an exit under `lib/` takes one.
  - **A1**, the build: `C1 == C2` at each step.
- **Mutants, every one run:** listed per step in §3. The seal and launcher mutants are
  copies linked by the probes, so each costs an emit, not a compiler build; the P and C
  mutants are compiler mutants in `tools/test/mutant.sh`, about eighteen, sized at step 0.
  Each mutant's red set is pinned in the front end, as `profile-target.sh` pins its own
  (`:214-230`).
- **Expected:** after step 1, Phase 158 green on the probe rows and R1; after each later
  step, green with that step's rows added; Phases 4, 5, 25, 98, 129 and 131 green
  throughout.
- **Done when:** Phase 158 reads every row above green, each mutant reddens its pinned
  rows, and a source with no profile and no label still emits the base compiler's bytes.

## 5. Residue and links

- **Deliberately unbuilt:**
  - The user's install, the group database and subordinate ranges kept clear of the
    launcher's group, staged files renamed into place: `ownership-and-trust/O15` (design
    PG8 (e), §5e row 23).
  - The block form of `nb-seal` and `nb-launch`: `lowering-and-emit/LE56`.
  - The image at rest and rolled back: `ownership-and-trust/O16`. The kernel's register
    copy: `ownership-and-trust/O14`. `mem` content under `memory`: `key-custody/KC89`. The
    privileged and full observer: `key-custody/KC62`, `KC95`. The trusted path:
    `key-custody/KC75`.
  - The battery's sealed gate installing the launcher: `unknown-program/UP24`.
  - Pools under `sealed` stay admitted; the general `mmap` crossing under `sealed` is
    refused until a fixed-argument form a program needs is classified into
    `seal-safe-crossings`.
- **Owed by this run, for the session:**
  - Research: OpenSSH's `sandbox-seccomp-filter.c` argument masks on `mmap` and
    `mprotect`, pinned, for §2's prior art (design §7 lists it too).
  - `records/author-calls.md:803` is ruled (b) and `LE98`'s question 9 settled; LE-52
    carried both here (§8). The `FD` row design §10h owed is FD-260 (pinned 2026-11-23);
    it corrects design §10a's throttle sentence (uid 0 is exempt, not `CAP_SYS_ADMIN`)
    and bounds §10f's `reboot(2)` row (firmware that autodetects at `_PTS` may clear the
    request on root's restart), both owed to a `revisit` of the design (§9).
  - The design's own residue stands (design §7): the eight `bug-classes` entries, the
    `doc-audit`s of [[banks/attack-position]] Shard 10 and [[banks/profile]] `:319-323`
    ([[banks/register-placement]] Shard 6 was audited at `366498d7`), and question 25's research, pinned
    since as FD-225 (a session manager's default hibernation policy, lockdown's rise-only
    rule, published secret holders on a host that hibernates). FD-223 pinned the hibernation
    image and the blocked mask (`records/findings.md:6473`).
- **Follow-on:** `E330`, `E301`, `E334`, `E336` built, in that order of need (§2); then
  `O15` consumes `bin/chirality launcher`.
- **Related:** [[arcs/lowering-and-emit-arc]] (`LE58`, `LE66`, `LE56`), `E330`, `E301`,
  `E334`, `E336`, `E257`, `E261`, `E263`, `E266`; [[arcs/crypto-primitives-arc]] `K68`;
  [[arcs/ownership-and-trust-arc]] `O14`, `O15`, `O16`; [[arcs/key-custody-arc]] `KC62`,
  `KC75`, `KC89`, `KC95`; [[arcs/unknown-program-arc]] `UP24`;
  [[decisions/decision-seal-entry-window]], [[decisions/decision-seal-user-namespace]],
  [[decisions/decision-seal-pid-namespace]], [[decisions/decision-profiles]];
  [[banks/profile]], [[banks/attack-position]]; `records/author-calls.md:769`, `:776`,
  `:789`, `:790`, `:792`, `:803`; FD-207, FD-208, FD-211, FD-215, FD-223.

## 6. SPEC audit, 2026-11-19

`pipeline-audit` at SPEC level, at `297fc720`. **Verdict: BLOCKED on a `revisit` of
`docs/arcs/parts/lowering-and-emit-LE58.md`**, not on an author call: fourteen FIXes, no
FLAG. Gated against design §5 to §7 and its re-audit (§9), `E330`'s, `E301`'s, `E334`'s
and `E336`'s SPECs, FD-208, FD-211 and `decision-seal-entry-window.md`, every source cited
at `HEAD`.

**The departure.** The SPEC's two lists and the walk are sound against the code, and
the audit would carry them. The design cannot stay as it reads beside them: PG5 (c)'s
rule refuses `nb-sys-mmap` once m4 is known, which refuses the seal's own step 4 and every
pool; the design's kept-out list and its self-undo path row omit the general `mmap`; and
a sealed program losing the `mmap` crossing is a refusal a user meets that no design line
or catalog clause states. That is new information against a settled design, so it goes
to `revisit`, and the SPEC is `blocked` until it lands (`design-to-spec`'s rule for a §2
refusal). If the revisit amends PG5 (c) to §2's form, the SPEC returns to `draft` and its
re-audit reads the delta only.

**The starter.** m1 agrees with FD-208 P4 (`records/findings.md:6123`): a launcher that
still holds root's capabilities at its own `execve` enters an unreadable image at
dumpable 1, and `decision-seal-entry-window.md:50-54` states it. FD-208 P3 and FD-211's
G-series start through `setpriv … sh -c`. The capless shell is the constraint those
probes already imply, carried at §4, not a departure from design §6's "through
`setpriv`".

**The install path.** `/tmp` is `root:root` 1777 here, and PG8 (b) refuses a held
directory with the other-write bit whatever the sticky bit, so the walk refuses it; `/`,
`/var` and `/var/lib` read `root:root` 555, 755, 755. `/var/lib` holds as chosen.

**Phase 158.** Free: `run_phase` lines reach 147 at `HEAD` and in the working tree; SPEC
claims run to 157 (`E213` 155, `E359` 156, `E198` 157); no design, arc, record or queue
line names 158.

**Prerequisites.** `E330`, `E301`, `E334`, `E336`: SPEC `audited`, ledger `design`
(`ledger.md:583`, `:554`, `:587`, `:589`), roster `specced` (`lowering-and-emit-arc.md:692`,
`:695`, `:696`; `emitted-speed-arc.md:582`). `K68`: `open`, `unminted`
(`crypto-primitives-arc.md:1346`). `LE56` `designed`, `O15` and `UP24` `open`. All as §2
states.

**Re-run measurements**, as root under `tools/contain/contain.sh -m 256 -t 60`, kernel
6.12.109, `suid_dumpable` 0, peak 8 MB: m1 and m2 reproduced on every mode (direct
`setpriv`: 0710, 0711 and 0755 at dumpable 1, the launcher at egid 4242 and 0; through
the shell: 0710 refused rc 126, 0711 at 0, 0755 at 1, the launcher at egid 4242 and 0); m4
reproduced. **m4b**, added: on a fresh secretmem page, `mprotect(PROT_NONE)` leaves the
`secretmem` line in `/proc/self/maps` and `munmap` removes it. Sources in the audit run's
scratchpad (`audit-probe/`), unarchived (§5).

**Prior art.** As §2 states; no new query. The OpenSSH seccomp argument-mask source stays
owed research (§5).

FIXes:

1. Eight design cites moved 10 to 12 lines at `67bd95cb`: `:411-435` to `:401-423`,
   `:492-701` to `:480-689`, `:950-956` to `:938-944`, `:453-457` to `:441-445`,
   `:475-484` to `:463-472`, `:558-637` to `:550-625`, `:530-534` to `:517-520`,
   `:872-937` to `:860-925`.
2. Three cites into `.planning/` (the bin lock twice, the `E308` precedent) removed or
   re-pointed to `E308 SPEC:293-296`: a tier violation.
3. §2: `sys-lib` lists 112 routines, not 108 (`sys.chiral:3063-3104`).
4. §2: `E301`'s roster state added (`emitted-speed-arc.md:582`, `specced`).
5. §2 and step 4: `signal-probe.prog` holds no label, and `E336`'s probes assemble in
   `zero-subject`'s pattern, which bypasses `emit-elf-m`; step 4 now finds the labelled
   fixtures that emit through `emit-elf-m` or `emit-elf-p` and leaves the rest.
6. §2: m1 cited to FD-208 P4 (`findings.md:6123`) and `decision-seal-entry-window.md:50-54`.
7. §2: the install directory is removed by an `EXIT` trap, so a killed run leaves no
   set-group-id file on the persistent root.
8. §2: the crossing classification answers the class m4 opens, unmapping or replacing the
   seal's page: `pool-close` unmaps only its `Pool` cell's range, `mprotect` unmaps
   nothing (m4b).
9. §2: "Refusals: none" rewritten as the PG5 (c) refusal it is; status `blocked`.
10. §2: probes m1 to m4 are archived (`records/probes/session-5ac3cc62-e360-sgid.tar.xz`).
11. Steps 3 and §4: `E334`'s phase named, 129.
12. Step 3: a mutant for P1 and P2 (`placement` dropped from `mf-known-clause`); design §6
    asks one for every parse row.
13. Step 2: a mutant for X14 (a launcher copy passing `argv` and `envp` through).
14. §5: the archive and audit bullets replaced by the revisit and the m4b archive owed.

Next: `revisit` on `docs/arcs/parts/lowering-and-emit-LE58.md` against probe m4.

## 7. SPEC re-audit, 2026-11-19

`pipeline-audit` at SPEC level, at `ae2b538a`, scoped to the delta of the LE-22 revisit
(`records/lowering-and-emit.md` LE-22): PG5 (c) as two lists walked from the entry, rows 9
and 11 out of both, PG6 step 4 through `nb-sys-mmap-shared-page`, gate row C8, the
hibernation window a named limit pending `records/author-calls.md:803`, and every design
cite past `:514` moved. **Verdict: PASS**, seventeen FIXes, no blocking FLAG. Question 25
(`:803`) is the author's and unreviewed; the design carries (a) until it is ruled, this
SPEC builds (a), and §1 names what (b) adds without settling it.

Read against: the design at `ae2b538a` (`:514-575`, `:642-657`, `:762-765`, `:790`, `:823`,
`:945-948`, `:1004-1010`); `target-linux.manifest:22-74`, `crossing-wraps.chiral:23-68`,
`sys.chiral:30-37`, `:99-108`, `:687`, `:697`, `:1354-1358`, `:1444-1455`,
`compile-emit.chiral:206-213`, `:274-307`, `ir.chiral:57-77`, `mach.chiral:618`, each at
`HEAD`; a grep at `HEAD` finding `nb-pool-create` and `nb-pool-close` the only callers of
rows 9 and 11. Phase 158 still free (`run_phase` lines reach 147). No measurement was
needed: the delta is text over code unchanged since `67bd95cb`, and m4b is archived.

**Prior art.** As §2 states. The fixed-argument sibling is OpenSSH's argument-masked
`mmap`, still unpinned and owed (§5); no new query.

FIXes:

1. §1: PG1 to PG8 span `:480-689` to `:480-727`, LE-22 named as PG5 (c)'s amendment.
2. §1: ten rows and crossings to eleven.
3. §1 Non-goals: the hibernation window as a named limit, (a) built, (b)'s additions
   named (host-state check before step 4, `(admit hibernation)`, a third flag, a
   fourteenth code), `:803` cited.
4. §2: design cites read at `ae2b538a`; no source changed since `67bd95cb`.
5. §2: the design's Order `:938-944` to `:1004-1010`.
6. §2, PG5 (c) row: the design column restated to the amended text; verdict
   `constrains` to `agrees`; rows 9 and 11 out of both lists; the seal maps through
   its sibling, so "the seal and the launcher reach `nb-sys-mmap`" dropped; the only
   callers of rows 9 and 11 measured.
7. §2, classified row: the design quote re-taken from the amended text; `:517-520` to
   `:572-575`; `sys.chiral:1443-1455` to `:1444-1455`.
8. §2, rows hand code reaches: `nb-sys-mmap` and `nb-sys-munmap` taken out of
   `seal-safe-rows` (the SPEC kept row 9 in), `-mmap` dropped from the seal's reach,
   eleven new rows.
9. §2, the seal's crossings: eleven, with `nb-pool-create`'s fixed arguments cited; the
   stale design-cite note replaced, since LE-22 re-took those cites.
10. §2, exit codes: (b)'s fourteenth cause named as unsettled.
11. §2 constraints: step 4 through `nb-sys-mmap-shared-page`, `munmap` out.
12. §2: the PG5 (c) refusal replaced by "Refusals: none", citing what LE-22 settled.
13. §2 probes: m4b archived (`session-5ac3cc62-e360-audit-m4b.tar.xz`).
14. Step 1: the eleventh row `nb-sys-mmap-shared-page` 9; step 4 through it; rows 9 and
    11 in neither seal list; `seal-lib` ten seal crossings; crossings 165 lines; PG6
    span `:550-625` to `:580-663`.
15. Step 3: `pg-relax` names the reaching function; `h8-around` runs under a sealed
    meet with or without a profile; C8 lands here; mutants for the walk stopping at a
    crossing (C8b), the row-list check (C8c) and `h8-around` (C8d).
16. §4: rows span `:860-925` to `:921-990`; C3 to the design's `setuid` row and
    crossing; the `mmap` leg moved to C8 with the pool and `munmap` legs; C8 (d) added
    for `h8-around`, a check with no row; the SPEC's end-to-end row renamed C9, since
    the design's C8 now names the `mmap` row (step 5 as well).
17. §5: the revisit and the m4b archive dropped as done; `:803` owed to the author;
    FD-223 pinned the hibernation image and blocked mask; `register-placement` Shard 6
    audited at `366498d7`; Related gains `:803` and FD-223.

Next: `E330`, `E301`, `E334`, `E336` built, then step 0; the author answers `:803`.

## 8. Revisit, 2026-11-23: the host's power readouts

Trigger: `records/author-calls.md:803`, ruled (b) 2026-11-22, with
`lowering-and-emit-LE98.md` §5e question 9 settled 2026-11-23 (`LE98.md:518`).
The design carries it at §10 (`lowering-and-emit-LE58.md` §10a to §10h;
`records/lowering-and-emit.md` LE-52). What this SPEC builds from it:

- **Step 1.** `nb-seal` takes four flags, `namespace-owner`, `starting-party`,
  `hibernation`, `unannounced-power` in that order, and runs steps 3b and 3c between
  3 and 4 on crossings it already holds (`nb-sys-open-ro`, `nb-sys-read`,
  `nb-sys-close`); no row, crossing or list changes, so PG5 (c)'s classification
  stands. Step 3b opens `/sys/power/state` and `/sys/power/disk` and reads neither,
  reads `/proc/cmdline` into a 4096-byte cell under the kernel's quote rule and `--`
  stop, and reads `/sys/kernel/security/lsm` and `lockdown`; step 3c reads the
  `MemoryOverwriteRequestControl` variable and its lock, each into an 8-byte
  cell, and judges 0 or 5 bytes, bits 0 and 4 of the request and a lock of 1
  or 2 (design §10a; §10 here). `nb-sys-open-ro`'s negative errno separates `ENOENT` (-2)
  from every other failure. Codes 93 to 98 (§2's row), one fd-2 line each; 3b's line
  names each route's answer.
- **Step 3.** `Admit` gains `ad-hibernation` and `ad-unannounced-power`;
  `mf-placement-value` covers an unknown atom and `mf-placement-repeat` a repeated
  one, as for the first two; the meet intersects all four; `seal-entry` loads four
  constants and `pg-entry-offender` reads four; `lower.md`'s paragraph names steps 3b
  and 3c and the two atoms.
- **The front end (§4).** Every row runs under forged passing readouts in its own
  mount namespace, the privilege X6 and X7 already use. An H row forges all three
  hibernation routes: H1's state (`disk` present, no token, `[none]` with `lockdown`
  in `lsm`) is every H row's base and the row varies only the route it tests, H5 all
  three, so the gate host's own command line or lockdown level never decides an H row;
  an M row replaces only the efivarfs fixture. R2 is the one row that reads the host
  unforged, and `observe.py host` is its independent reader (about 40 lines, inside
  step 1's 160), started as the subject is, through the capless shell at uid 65534, so
  a file the subject cannot read reads *unread* to both.
- **Rows** (design §10g): H1 to H5, M1, M2 and R2 as written there, on the step 1
  probe with fixed flags and again on compiled programs at step 3; P1, P2, P6 and C5
  widened (§4). Two legs added for design §10d's partial reads, which §10g leaves
  untested: H5 gains a `/proc/cmdline` of more than 4096 bytes whose first 4096 end in
  `hibernate=no` and whose token runs on as `hibernate=nocompress`, a `nocompress`
  the kernel reads (LXHIBERNATEC:1389), exiting `seal-hibernate-unread` because the
  cell fills; M2 gains the variable at 6 bytes, `07 00 00 00 11 00`, exiting
  `seal-power-mor-unread`.
- **Mutants.** Copies of `nb-seal` linked by the probe, no compiler rebuild: step 3b
  dropped (H1); step 3c dropped (M1); route (i) passing a present `disk` (H2); route
  (ii) without the `--` stop, splitting inside quotes, matching a prefix (H3, three);
  route (iii) without the `lsm` test (H4); an unread route counted as a pass and as
  *no* (H5, two); the bit test dropped (M1); an unread variable counted as set (M2);
  the third and fourth flags swapped (H1's and M1's admission legs); the filled
  `/proc/cmdline` cell scanned as read (H5's fill leg); a variable of 5 bytes or more
  read at its fifth byte (M2's 6-byte leg). Compiler mutants
  in `mutant.sh`: each new atom dropped from the parse (P1, P2, two); C5's union
  mutant reaches the new atoms with no copy of its own. Each red set pinned.
- **Host stop.** None for the readouts: every readout but R2's is forged, and R2
  compares the seal's verdict with `observe.py host`'s on whatever the host shows. The
  re-audit added one for the phase (§4): root outside the initial user namespace.
- **Probe m5** (design §10h): shredtower at kernel 7.3.5 refuses at both steps
  unforged, and the four forgeries took in a private mount namespace
  (`records/probes/session-5ac3cc62-le58-rv.tar.xz`). §2's gate host, 6.12.109 on the
  VM, was not read; R2 reads it at step 1.
- **Status.** `draft`, for a bounded SPEC re-audit of this section and the lines it
  touched: §1's deliverable, chosen shape and non-goal, §2's exit-code row and
  constraint line, step 0, step 1, step 3's wrapper line, §4's front end, P1, C5, R1,
  and §5. The rest stands as the 2026-11-19 re-audit passed it.

Next: a bounded `pipeline-audit` at SPEC level of the LE-52 parts; then `E330`, `E301`,
`E334`, `E336` built and step 0.

## 9. SPEC re-audit, 2026-11-23: the LE-52 parts

`pipeline-audit` at SPEC level, at `3e29b44a`, bounded to §8 and the lines it touched.
**Verdict: BLOCKED on one author call**, eight FIXes. Gated against design §10,
`records/author-calls.md:803` and `:821`, `LE98.md:301`, `:392-394`, `:518`, FD-225,
FD-257 and FD-260.

**The readings.** FD-260 (this run's research, 2026-11-23) pins the v6.12 sources,
EDK2's header and the TCG specification, and bears out every reading steps 3b and 3c
take: `next_arg`'s quote toggle and `--` stop, `__setup`'s prefix match, `HIBERNATION`
selecting the callbacks `PM_SLEEP` needs, efivarfs serving the attribute word then one
byte at 0644, the stub writing `0x01` only where firmware made the variable. Two
corrections fall on the design and change no rule here: the efivarfs throttle exempts
uid 0, not `CAP_SYS_ADMIN`; and with `DisableAutoDetect` clear, firmware that detects a
clean shutdown at ACPI `_PTS` may clear the request on root's `reboot(2)`, since v6.12
runs `_PTS(5)` on every `kernel_restart`. That is a root path, inside the rung-1 trust
design §10a already concedes for root's efivarfs write, so §10f's `reboot(2)` row
overstates and the reset button, the watchdog and the emergency restart stay covered.
Both go to a `revisit` of the design (§5).

**Reset to safe (`:821`).** Each readout's three answers are closed and *unread*
refuses. Two partial reads design §10d names had no row: a filled `/proc/cmdline` cell,
where a truncated `hibernate=nocompress` reads `hibernate=no` and a scan of the cell
would pass a host the kernel hibernates, and a variable longer than 5 bytes. A leg and
a mutant each (FIX 7, 8).

**Probe m6**, on shredtower through `tools/contain/remote.sh -m 256 -t 120` (kernel
7.3.5, rc 0, 10 MB peak under 256): a reference reader of design §10a's rule run as a
capless uid 0 (a mode-000 file refused, checked first) over 25 forged legs, H1 to H5 and
M1, M2 with the two added, each in its own private mount namespace on the real paths,
canonical and fifteen readout mutants side by side. Every canonical verdict matched its
row. Red sets: step 3b dropped on H1, H2b, H3c to H3f, H4c, H5a, H5c; step 3c dropped on
M1a to M1d, M2b to M2d; route (i) passing a present `disk` on H2b (and every leg with
`disk` present); no `--` stop on H3c; splitting inside quotes on H3d; a prefix match on
H3f; no `lsm` test on H4c; unread as pass and unread as *no* on H5a, H5c; the bit test
dropped on M1a; an unread variable as set on M2b to M2d; the flags swapped on H1b, M1e;
the filled cell scanned on H5c only; a 5-or-more length on M2d only. A reader taking
bit 0 from the attribute word's first byte, not a SPEC mutant, reddened M1a. R2 on the
unforged host reads `seal-hibernate-host`, routes *no*, *no*, *no*. Without the base
forgeries of FIX 5 the gate host's own command line or lockdown level would decide H1 to
H4. The model checks the row matrix and the forgeries on real paths; the seal's own
mutants are run by Phase 158. Archived in
`records/probes/session-5ac3cc62-e360-reaudit.tar.xz` (no ELF).

**FIXes.**

1. Step 2: the installed canonical image passes four flags, `(0, 0, 0, 0)`.
2. §4: the phase host-stops as root outside the initial user namespace, where every
   canonical row would read `seal-userns` and 4242 cannot be mapped; §8's host-stop
   line says so.
3. §4 C5: the `hibernation` and `unannounced-power` pair runs through the launcher, since
   a readable direct run exits `seal-window` at step 0 before step 3b.
4. §5: the owed `FD` row is FD-260; the design revisit it calls for is named.
5. §8: every H row forges all three routes from H1's base; an M row replaces only the
   efivarfs fixture.
6. §8: `observe.py host` starts as the subject does, at uid 65534.
7. §8: H5's filled-cell leg and its mutant.
8. §8: M2's 6-byte leg and its mutant.

**Boundary with `LE98`.** Holds. This SPEC carries the `unannounced-power` atom, its
parse, the meet and its `seal-entry` constant; `LE98`'s step 5e (`LE98.md:301`,
`GetNameOwner(org.freedesktop.login1)`, `seal-power-none`) reads it after step 4. No
row here tests `login1`, and none of `LE98`'s rows tests 3b or 3c.

**Prior art.** Windows locks the request at `0x11` (MSMORLOCK2:15), bit 4 set so firmware
never autodetects, and BitLocker sets it before keys reach memory (MSBLCOUNTER:758); the
kernel's stub sets `0x01` and asks userland to clear it at a clean shutdown; no Linux
userland that sets or clears it was found (FD-260 §9). FD-225 found no secret holder
refusing a hibernating host. The seal's reading of bit 0 alone follows the stub, the
only Linux setter.

**FLAG, author call.** *Where do Phase 158's executed rows run?* Every X, V, I, H, M
and R row runs a set-group-id launcher at `root:4242` and a canonical seal that refuses
a non-initial user namespace. `tools/contain/remote.sh`, the route off the VM, runs as
the unprivileged user shea inside a user namespace (`remote.sh:7-9`, `:29-30`): there
the canonical exits `seal-userns` 84 before any other step, and gid 4242 is unmapped.
The VM has root in the initial namespace but runs no builds or suites
(`records/author-calls.md:828`; the author, 2026-11-22). Options: (a) a root entry on
shredtower for Phase 158 alone, sudoers-granted as `chirality-cgroup-enter` is
(`tools/contain/shredtower-cgroup.sh:29`), running the phase in the initial namespaces
under `contain.sh`'s cap; (b) images and mutant copies emitted on shredtower, the rows
run on the VM as root; (c) the executed rows host-stop everywhere until `O15`'s install
exists. Recommended: (a), the one that runs every row on the build host; (b) splits a
gate across two hosts and two kernels, and (c) leaves PG6 and PG8 with no executed row.
Until it is answered the gate cannot read green anywhere a suite may run, and FIX 2
makes it host-stop instead of reading red.

Next: the author answers the FLAG; a `revisit` of design §10a and §10f against FD-260;
then `E330`, `E301`, `E334`, `E336` built and step 0.

## 10. Revisit, 2026-11-23: step 3c against FD-260

Trigger: FD-260 (`records/findings.md:7110`), carried by design §10a, §10c,
§10d to §10h as revisited (`records/lowering-and-emit.md` LE-54). Bounded to
step 3c's rows; §9's Phase 158 FLAG stands as written, and the status stays
`blocked` on it.

- **The rule.** Step 3c passes only when the request reads exactly 5 bytes
  with bits 0 (`ClearMemory`) and 4 (`DisableAutoDetect`) set and the lock,
  `MemoryOverwriteRequestControlLock-bb983ccf-151d-40e1-a07b-4a17be168292`,
  reads exactly 5 bytes with its fifth 1 or 2. Bit 0 alone, the stub's `0x01`,
  refuses: a firmware may drop it at a clean shutdown it detects at ACPI
  `_PTS`, which v6.12 runs on root's `reboot(2)`. The seal reads and never
  writes (design §10a): no crossing, row or list changes, so PG5 (c) stands.
- **Step 1.** After the request, the seal opens and reads the lock through
  the same `nb-sys-open-ro`, `nb-sys-read`, `nb-sys-close`, into an 8-byte
  cell. Order: request `ENOENT`, empty or bit 0 clear, `seal-power-mor` 95;
  bit 4 clear, `seal-power-mor-autodetect` 97; lock `ENOENT`, empty or 0,
  `seal-power-mor-unlocked` 98; any other open error on either, a length
  other than 0 or 5, or a lock above 2, `seal-power-mor-unread` 96. One fd-2
  line each; 95's names both readings of an absent request (no efivarfs
  there, or no variable), since telling them apart takes `fstatfs`, which the
  seal does not hold. Size: step 3c 40 lines of `nb-seal`, up from 25.
- **Fixtures (§4).** Every row's efivarfs tmpfs holds the request at
  `07 00 00 00 11` and the lock at `07 00 00 00 01`; an M row replaces either.
- **Rows** (design §10g): M1 the request at `00`, `10`, absent, empty, under
  another GUID, each 95, and the `(admit unannounced-power)` build running at
  `00` with no lock; M2 the request at 4 or 6 bytes or mode 000, the lock at 4
  bytes, mode 000 or reading 3, each 96; M3 the request at `01`, lock 1, 97;
  M4 the request at `11` with the lock absent, empty or 0, each 98, and the
  request at `11` or `13` with the lock at 2 running. R1 counts nineteen codes
  in 80 to 98. R2 reads both variables unforged, `observe.py host` by the
  same rule.
- **Mutants.** Added to §8's copies of `nb-seal`: the `DisableAutoDetect`
  test dropped (M3); the lock read dropped (M4); a lock of 0 counted as
  engaged (M4); the two new codes swapped (M3, M4). The bit test dropped now
  reddens M1's `00` leg and M3. Each red set pinned.
- **Probe m7** (design §10h), read-only on shredtower: both variables
  `07 00 00 00 00`, immutable, efivarfs read-only, `kexec_load_disabled` 1;
  R2 there reads 95 (`records/probes/session-5ac3cc62-le58-3c.tar.xz`).

Next: a bounded `pipeline-audit` at SPEC level of this section and the lines
it touched (§1's deliverable sentence, §2's exit-code row and census, step 0,
§4's front end, the M and R1 rows, §8's step 1 and M2 leg); §9's FLAG answered
by the author.

⚑ *2026-11-23, for the build: `tools/contain/shredtower-seal-root.sh` (`6bf55575`, `records/author-calls.md:839`) refuses to install until Phase 158's `placement.sh` and `observe.py` exist and every file the pinned scripts reach resolves statically: `tools/test/mutant.sh:176` (`bash "$MUT_HERE/$2"`) must take a fixed path or a reviewed entry in the helper's map; a command run by variable path (`$JB_REPO/bin/chirality-bin`) or a subprocess started from Python must start the subject at uid 65534 with groups cleared, never execute a checkout-built file as root. The author installs the helper at the commit that lands this gate.*
