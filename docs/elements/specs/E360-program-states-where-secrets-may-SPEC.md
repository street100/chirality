---
element: E360
slug: program-states-where-secrets-may
title: "**A program states where its secrets may live and who may watch it, and a sealed image is entered only through a launcher that checks its …"
design: arcs/parts/lowering-and-emit-LE58.md
status: draft
updated: 2026-11-19
---

# E360 SPEC: **A program states where its secrets may live and who may watch it, and a sealed image is entered only through a launcher that checks its …

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/lowering-and-emit-LE58.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

## 1. Deliverable

- **After this runs:** a profile may state `(placement (secrets registers|memory)
  (observer sealed|open [(admit namespace-owner starting-party)]))`; the compile meets
  every profile's statement, defaults an unstated axis to the strongest value when the
  image holds a secret, and refuses an image whose composed facts fall short (`pg-mem`,
  `pg-unsealed`, `pg-relax`). A sealed image's entry is a generated `seal-entry` that runs
  `nb-seal` before the program's first instruction, and beside it the compiler emits, per
  install path, a set-group-id launcher that walks its fixed path on `O_PATH` descriptors,
  checks root's install, gives the image a fixed argv and an empty environment, and
  `execveat`s the descriptor it checked (`pg-launch-path`, `pg-launch`). Every seal and
  launcher failure exits with its own code and one line on fd 2. Phase 158 holds each
  check with a run mutant. A source with no profile and no label emits today's bytes.
- **Chosen shape:** Shape A with M2 (design §5, `lowering-and-emit-LE58.md:411-435`): a
  clause on the profile judged at emit over the closed image, and a registered seal
  routine run first by a generated entry wrapper. The entry path is `:790` ruled (f) with
  (g) (`records/author-calls.md:790`, `docs/decisions/decision-seal-entry-window.md` §8),
  with `:789` and `:792` settled (`decision-seal-user-namespace.md` §6,
  `decision-seal-pid-namespace.md` §5, §7). The obligations are PG1 to PG8 (design §5b,
  `:492-701`). Not re-argued here.
- **What lands, by file** (paths at `HEAD`; after `E330` they sit under
  `lib/lowering/lower/` and the stems carry `E330`'s names):
  - `lib/lowering/tal/target-linux.manifest`: ten rows, `seal-safe-crossings`,
    `seal-safe-rows`, `launch-rows` (step 1).
  - `lib/lowering/tal/sys.chiral`: the ten fixed-argument crossings, `nb-seal`,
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
  - The design's owed rows and bank audits (design §6 owed rows, §7). Session residue, §5.

## 2. What the code forces

Measured 2026-11-19 at `67bd95cb`. The working tree carries another lane's uncommitted
edits in `lib/lowering/tal/sys.chiral`, `target-linux.manifest`, `crossing-wraps.chiral`,
`lib/ports/fd.port`, `sock.port`, `tools/syscall-map/` and `tools/test/run-tests.sh`;
every line cited below is `git show HEAD:<path>`.

### The prerequisites, measured

| prerequisite | E360 takes from it | state, measured | stops step |
|---|---|---|---|
| `E330`, chirality lower | the move of `lib/lowering/tal/` to `lib/lowering/lower/` and the stem renames every lowering target here reads | SPEC `audited` (`docs/elements/specs/E330-chirality-lower-defined-built-SPEC.md` frontmatter); ledger `design` (`docs/elements/ledger.md:583`); roster `specced` (`docs/arcs/lowering-and-emit-arc.md:692`); queued behind the bin LOCK (`.planning/DISPATCH-QUEUE.md`, last block). Its step 3 moves the files and counts 56 import lines in 40 files (`E330 SPEC:376-387`), and its step 5 renames the stems compile-front and compile-emit read (`:414`) | 1, 2, 3 |
| `E301`, rd-packed | the label map `emit-elf-m` builds from `nfns` (`E301 SPEC:67`, `:447`), the emit path `seal-entry` joins as hand TAL | SPEC `audited`; ledger `design` (`ledger.md:554`) | 3 |
| `E334`, a calling convention on the type | C5, the entry at `cv-own`; J2 and J3, a hand label is never `cv-known` and the entry row is refused at `cv-known` (`E334 SPEC:510-511`) | SPEC `audited`; ledger `design` (`ledger.md:587`); roster `specced` (`:695`) | 3 |
| `E336`, a secret stays in registers | `Rung` and `SecSig` (its step 1), `sec-census` (its step 7, `E336 SPEC:369-371`) | SPEC `audited`; ledger `design` (`ledger.md:589`); roster `specced` (`:696`); `tt-sec`, `rung-mem` and `sec-census` appear nowhere under `lib/` or `prog/` (grep at `67bd95cb`), and `NFn` has no `secret` field (`lib/typing/erased-nf.chiral:53`) | 4 |
| `crypto-primitives/K68` | a compiled label | roster `open`, `unminted` (`docs/arcs/crypto-primitives-arc.md:1346`) | 5 |
| `E257`, `E263`, `E266`, `E261` | `openat2`, `pidfd_open` and `fstat` crossings; `arity-offender`; `tail-areas` and `x64-self-calls`; H8 keyed on the crossing | built (`ledger.md:510`, `:516`, `:519`, `:514`) | none |
| `lowering-and-emit/LE56` | the block form | roster `designed`, `unminted` (`lowering-and-emit-arc.md:697`) | none: residue |
| `ownership-and-trust/O15`, `unknown-program/UP24` | the user's install; the battery's sealed gate | roster `open`, `unminted` (`docs/arcs/ownership-and-trust-arc.md:68`, `docs/arcs/unknown-program-arc.md:175`) | none: residue |

Step 0 lands now. Steps 1 to 5 stop until their rows land, and the table names which.
The design's Order is the same (`lowering-and-emit-LE58.md:950-956`).

### The targets

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| the clause whitelist and its parse (PG1) | `placement` beside `memory` and `total` (`parse.chiral:959-962`, `:1064-1092`) | `mf-known-clause` at `:959-962`; `mf-check-clauses` checks each head and `(total)`'s arity (`:964-985`); `mf-find-clause` returns the first clause with a head (`:989-1008`), so a second `(memory …)` is ignored today; `MfErr` is a closed sum (`:835-857`) read by `mf-msg` (`:859-879`) | **constrains.** Four `MfErr` arms and their `mf-msg` lines; a second `(placement …)` clause in one profile is refused `mf-placement-repeat` in `mf-check-clauses`, since `mf-find-clause` would read the first and drop the second |
| `Profile` and its match sites | one field across five sites | `(data Profile () (mk-profile name ports target memory total))` at `kernel.chiral:69-70`; matched at `kernel.chiral:273`, `port-gate.chiral:91`, `totality-check.chiral:134`, `compile-front.chiral:432`, built at `parse.chiral:1089`; no other `mk-profile` under `lib/`, `prog/` or `tools/` | agrees. `PlaceDecl`, `SecAx`, `ObsAx`, `Admit` sit beside `Profile` in `kernel.chiral` |
| the projection to emit (PG2) | "carried to emit as the ports are (`:491`)" | the ports ride `fr-ok` (`compile-front.chiral:457-458`, `:490-491`), matched by 7 sites outside the compiler (`prog/e185-apply-word.prog:120`, `e188-apply-spine.prog:62`, `e259-region-buffer.prog:145`, `e270-entry-probe.prog:28`, `optimizer-census.prog:210`, `tail-area-census.prog:162`, `tools/test/samples/e284/op-probe.prog:102`). `ca-round` holds the `Sig` beside the `FR` (`compile-all.chiral:33-38`) and passes `ports` to `emit-elf-m` at `:51` | **constrains.** `placement-manifest` is defined in compile-front beside `ports-manifest` and called in `ca-round` on `(sig-profiles sig)`; `FR` keeps five fields and the seven sites stay as they are |
| the emit entry | the requirement read at emit | `emit-elf-m nfns lits entry ports` (`compile-emit.chiral:450-493`), called by `compile-all.chiral:51` and by `prog/e263-n-ary-return.prog:114`, `prog/e266-tail-stack.prog:267`, `:281`, `:285`, `prog/tail-area-census.prog:167`; `emit-elf` is already a face of it (`:495-499`) | **constrains.** `emit-elf-p nfns lits entry ports place` is the entry; `emit-elf-m` becomes a face passing the empty meet, so its callers stay and the default still reads their census |
| the image the seal joins | "the stub is unchanged", and a source with no profile and no label emits today's bytes (design §5a, row C4) | `link-lib` is `wrap-*` plus all of `sys-lib` (`sys-linkage.chiral:111-112`), appended to every image (`compile-emit.chiral:453`); `sys-lib` lists 108 routines, `nb-sys-execve-t` and `nb-sys-fork-t` among them (`sys.chiral:3063-3104`). `buf-lib` is linked only when the object uses it (`with-buf-lib`, `compile-emit.chiral:443-446`) | **constrains.** `nb-seal` and its crossings sit in `seal-lib`, appended only under a sealed requirement, and `nb-launch` in `launch-lib`, appended only to a launcher image. Added to `sys-lib` they would grow every image and redden C4 |
| what "a crossing the image calls" is (PG5 (c)) | the seal-preserving set is "a list of registry names", the image judged by the rows it calls | a ti-sys is keyed by its enclosing function's name (`sys-check.chiral:43-46`, `:70-71`); the registry holds 53 rows (`target-linux.manifest:22-74`); the object reaches the outside through 46 crossings by their entries (`crossing-wraps.chiral:23-68`, `compile-emit.chiral:220-234`), some routed straight to a row (`mmap` to `nb-sys-mmap`, `:35`) and some to a hand routine that reaches several rows (`pool-create` to `nb-pool-create`, `:61`). `nb-pool-create` calls `nb-sys-mmap` with address 0, `PROT_READ\|PROT_WRITE` and `MAP_SHARED` fixed (`sys.chiral:1354-1358`); the `mmap` crossing passes all six arguments from the program (`process.port:16`, `sys.chiral:99-102`). A whole-image scan meets every row, since `sys-lib` is linked whole | **constrains.** The set is two lists in the manifest. `seal-safe-crossings` names the crossings a sealed object may call (H8's key, `compile-emit.chiral:276`); `seal-safe-rows` names the rows hand library code may reach. The judge walks `ti-callee` edges from the entry (`ir.chiral:57-77`; the TAL has no indirect call, `:21-39`) with `x64-self-calls` as seed edges (`mach.chiral:618`); at a crossing entry it checks the crossing and stops; a direct object call to a crossing's wrapper is refused, H8's `h8-around` (`compile-emit.chiral:304-306`) made profile-independent under `sealed`; any other function holding a ti-sys is checked against the row list. `mmap` stays out of the crossing list: `MAP_FIXED` over the seal's secretmem page releases the file and the hibernation inhibit with it (probe m4 below; LXSECRETMEMC:117-119, `:261`), and `nb-pool-create`, the seal and the launcher reach `nb-sys-mmap` only with fixed arguments |
| today's crossings, classified (PG5 (c)) | "each of today's rows is classified at SPEC, `execve` and `execveat` against PG7" | the 46 crossings at `crossing-wraps.chiral:23-68` | **classified.** In `seal-safe-crossings`: `put`, `print`, `trace`, `halt`, `exit`, `read`, `open-ro`, `close`, `run-elf`, `poll`, `nb-poll`, `read-key`, `mprotect`, the six terminal `ioctl` crossings and `nb-tiocsctty`, `open-rw`, `open-create`, `write-fd`, the nine socket crossings, `fd-close`, `fcntl`, `nb-setsid`, `nb-dup2`, `spawn-in-pty`, the four `pool-*`, `raw-proc-spawn`, `wait`, `signal`, `heap-allocated`. A fork leaves the child dumpable 0 with the secretmem mapping and the dropped group (p5, PG7), and an `execve` leaves no old page and no group (PG7); none of these sets dumpable, changes an id or attaches a tracer. Out: `mmap`, the row above. A crossing added later is out until a commit classifies it (design `:530-534`) |
| the rows hand code reaches | (silent) | the seal reaches `nb-sys-open-ro`, `-read`, `-close`, `-ftruncate`, `-mmap`, `-write`, `-exit-group`, `-pidfd-open`, `-fstat-ino` and its new rows; the substrate reaches `nb-sys-mprotect` and `nb-arena-fail` (`compile-emit.chiral:230-234`); the crossings' own routines reach their rows | `seal-safe-rows` holds every row at `target-linux.manifest:22-74` except `nb-sys-execve`, `nb-sys-execveat`, `nb-sys-fork`, which only the classified spawning crossings reach and which are listed only through them, plus the ten new rows. A row no list names refuses by absence |
| the seal's crossings | ten fixed-argument siblings | `nb-sys-open-ro` fixes `O_RDONLY` (`sys.chiral:30-37`); the `ioctl` siblings share row 16 (`target-linux.manifest:30-35`); a crossing that returns a field allocates its buffer and reads it back, `nb-sys-fstat-ino` (`sys.chiral:697-721`); `nb-sys-exec-elf` writes argv and envp in its own frame (`:277-301`) | agrees. The design's `:697` and `:711` for the `E257` crossings read `:687` (`nb-sys-pidfd-open`) and `:697` (`nb-sys-fstat-ino`) at `HEAD`; `:790` is `nb-sys-open-rw`'s comment naming `nb-sys-open-ro`'s fixed flag |
| the wrapper (PG5 (a)) | a `TIFn` at `cv-own`, arity one, tail-calling the entry | the stub calls the entry with the 4 arena cells set and exits with its result (`compile-emit.chiral:118-122`); `entry-gate` holds the entry to one domain (`compile-front.chiral:546-556`); `arity-offender`, `tail-areas` and the stub's reservation read the entry label (`compile-emit.chiral:454`, `:467`, `:479`, `:493`); under `E334` a hand label is `cv-own` (J2) and an entry row at `cv-known` is refused (J3) | agrees. Under `sealed`, `emit-elf-p` hands `seal-entry` to those three readers as the entry; `seal-entry` is a hand label, so `cv-own` holds with no row in `E334`'s table |
| the census (PG3, PG4) | `sec-census` over the placed defs | `E336` specs `sec-census : (List (Pair Str SecSig)) -> (List (Pair Str (Pair Bool Bool)))`, the def's name and two flags (`E336 SPEC:369-371`), over the map `emit-elf-m` builds from `nfns` (`:217-219`) | agrees; `pg-mem` names the def (design FIX 7) |
| executed fixtures holding a hand-set label | (silent) | `E336`'s executed rows emit hand-labelled `NFn`s through `emit-elf-m` and run them (`tools/test/samples/e336/zero-exec.prog`, step 7; `signal-probe.prog`, step 9, `E336 SPEC:355`, `:398-412`) | **constrains.** Under the default these images become sealed and exit `seal-window` from the suite's readable build. Step 4 points each at `emit-elf-p` with an explicit `open`, the declaration a measuring instrument takes (design §5e rows 6 and 13) |
| the launcher's input | "a chirality image emitted from one input, the sealed image's absolute install path" | the compiler binary reads one source from fd 0 and compiles `compile-main` (`prog/compiler.prog:9-18`); `bin/chirality` dispatches `compile`, `run`, `check`, `test` (`bin/chirality:217-220`) | **constrains.** A blob that is exactly one form `(launcher "<path>")` routes, in `prog/compiler.prog`, to `emit-launcher`; `bin/chirality launcher <abs-path> -o <out>` writes that blob. A source file is never that one form, since it compiles `compile-main` |
| exit codes (PG6, PG8 (b)) | one code per cause, distinct from the stub, the runtime, the arena and the launcher | the stub and `wrap-halt` exit 1 (`compile-emit.chiral:132-136`, `sys-linkage.chiral:72-78`); `nb-arena-fail` and `nb-sys-exec-elf` exit a negative errno, 123 to 255 in the low byte (`sys.chiral:118-122`, `:847`); a spawned child's failed exec exits 127 (`:2658`, `:2709`); a judge's host stop is 99 (`tools/test/judge.sh:62-68`); the shell takes 126 and 127. A program's own result is any code and is outside the rule (design PG6) | **constrains.** `seal-window` 80, `seal-provenance` 81, `seal-group` 82, `seal-dumpable` 83, `seal-userns` 84, `seal-userns-unread` 85, `seal-proc` 86, `seal-traced` 87, `seal-perf` 88, `seal-hibernate` 89, `launch-open` 90, `launch-provenance` 91, `launch-exec` 92. Step 0 re-runs the census |
| the gate's install | `root:G` 0710 and 2755 in a root-only chain, `G` outside every mapped range | measured below: `/tmp` is 1777, which PG8's walk refuses; `/`, `/var`, `/var/lib` are `root:root` 555, 755, 755 on virtiofs, which honours set-group-id and the mode bits for the guest; `/etc/subgid` holds `node:100000:65536`; gid 4242 is unassigned | **constrains.** The gate installs under a fresh `/var/lib/chirality-e360-<pid>/`, removed on exit; `G` is 4242 once step 0 shows it absent from `/etc/group` and every subgid range, else the phase host-stops |
| the gate's starter | "the program and its observer at one unprivileged uid through `setpriv` with its groups cleared" | probe m1: `setpriv --reuid --regid --clear-groups --inh-caps=-all --bounding-set=-all IMAGE` executes a `root:4242` 0710 image the uid cannot reach, which enters at dumpable 1: `setpriv`'s own `execve` still holds root's effective capabilities, FD-208 P4. Probe m2: through a capless intermediate, `setpriv … /bin/sh -c 'exec IMAGE'`, the 0710 image is refused `EACCES`, a `root` 0711 image enters at 0, a 0755 image at 1, the 2755 launcher at egid 4242 and dumpable 0; FD-211's probes start the same way (`records/findings.md:6201`) | **constrains.** Every executed row starts its subject through the capless intermediate. Started straight from `setpriv`, X8, X9 and V1 read the wrong dumpable and pass the mode check |
| observers that attach | `PTRACE_ATTACH`, `PTRACE_SEIZE`, a `PTRACE_TRACEME` tracer (`step-count.py`) | no gate in `tools/test/` attaches, runs `setpriv` or `unshare`, or calls `python3` beyond a comment (`check-cli.sh:4`); `strace`, `gdb` and `perf` are absent from the VM; `tools/bench/step-count.py` traces through a ctypes `ptrace` binding (`:62-68`), and the design names it as X4's tracer | **constrains.** `tools/test/samples/e360/observe.py` carries the attach, seize and `process_vm_readv` legs on `step-count.py`'s binding; X4 and X10 run `step-count.py` itself. A host without `python3` host-stops the rows that need it |
| host facilities | memfd_secret, `PIDFD_GET_USER_NAMESPACE`, root | kernel 6.12.109, `suid_dumpable` 0, `perf_event_paranoid` 2, no Yama, `RLIMIT_MEMLOCK` 8192 KiB (probe m3); p7 and p13 measured both calls (design §2) | agrees. The phase host-stops (`tools/test/judge.sh:27-30`) when not root, below 6.11, or without `memfd_secret`, so a row never reads green on a host that cannot run it |
| the phase number | first free, `records/author-calls.md:73` | `run_phase` lines reach 147 (`tools/test/run-tests.sh:437` at `HEAD`); SPEC claims run to 157 (156 `E359`, 157 `E198`); no SPEC, design or queue line names 158 | **Phase 158.** Step 0 re-checks |
| names | `nb-seal`, `seal-entry`, `nb-launch`, `launch-entry` | no label by these names under `lib/` or `prog/`; "seal" already names `E258`'s form (`lib/lowering/upper/seal-erase.chiral:174`, `lib/module/loader.chiral:485-509`), a different word with no shared label | agrees |

- **Constraints carried into §3:** a second `(placement …)` clause refused (step 3); the meet
  computed in `ca-round` and `FR` unchanged (step 3); `emit-elf-p` with `emit-elf-m` as a
  face (step 3); `seal-lib` and `launch-lib` linked on use (steps 1 to 3); the set as two
  lists judged by a walk from the entry, `mmap` out (steps 1 and 3); the launcher's input
  as a one-form blob (step 2); the exit codes 80 to 92 (steps 1 and 2); labelled executed
  fixtures pointed at `open` (step 4); the gate's install under `/var/lib`, its starter
  through a capless shell, its attach legs in `observe.py` (step 1 onward).
- **Refusals:** none. The code constrains the shape at the points above and admits it at
  each. Two design sentences read narrower than the code: PG5 (c)'s "a list of registry
  names" and PG6 step 4's bare `nb-sys-mmap`. The two lists keep the design's mechanism, an
  allow-list in the target registry refusing by absence, and are recorded for the SPEC
  audit to weigh against a `revisit`.

### Probes this run

Run 2026-11-19 as root under `tools/contain/contain.sh -m 256 -t 60`, kernel 6.12.109,
subjects at uid 65534. Sources in this session's scratchpad (`sgid/`), unarchived (§5).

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
  published form of judging `mmap` by its arguments and of the fixed-argument sibling.
  Unpinned; owed research (§5).
- **Linking on use** is the tree's own: `with-buf-lib` (`compile-emit.chiral:443-446`).
- **Queries that matched nothing.** `records/findings.md` grepped 2026-11-19 for
  `MAP_FIXED`, `SC_ALLOW`, `sandbox-seccomp`, `argument mask`: none.

## 3. Change plan (ordered, commit-sized)

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same blob until
> two consecutive agree, a non-empty check before every `cmp`, a stop at `C4`. A
> comment-only edit counts. One lib-touching build is in flight at a time; each takes the
> `bin/chirality-bin` line in `.planning/DISPATCH-QUEUE.md`, builds in a worktree of
> `HEAD` so another lane's uncommitted hunks never enter a blob, and re-runs on `HEAD`
> before landing.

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
  against 80 to 92; gid 4242 absent from `/etc/group` and every `/etc/subgid` range; one
  mutant compiler build's time and peak under `contain.sh`, since steps 1 to 4 declare
  about eighteen (the `E308` precedent, `.planning/DISPATCH-QUEUE.md:1385`).
- **Size:** S.

### Step 1: the registry rows, the seal's crossings and `nb-seal` (stops on `E330`)

- **Target:** `target-linux.manifest`; `sys.chiral`; `prog/e360-seal-probe.prog` (new);
  `tools/test/placement.sh` (new), `tools/test/samples/e360/`, `tools/test/run-tests.sh`
  (one line), `tools/test/mutant.sh`; `docs/definitions/syscall-map.md` regenerated by
  `tools/syscall-map/syscall-map.py --md` once the lane editing it has landed.
- **Change:**
  - Ten rows: `nb-sys-get-dumpable` 157 (`PR_GET_DUMPABLE`), `nb-sys-set-undumpable` 157
    (`PR_SET_DUMPABLE`, 0), `nb-sys-open-self-exe` 257 (`AT_FDCWD`, `/proc/self/exe`,
    `O_PATH|O_CLOEXEC`), `nb-sys-fstat-own` 5 (returns its 144-byte `struct stat` cell,
    or a negative errno; the caller reads `st_mode`, `st_uid`, `st_gid` at offsets 24,
    28, 32 as 32-bit fields), `nb-sys-getresgid` 120 (its three `gid_t *` arguments point
    at offsets 0, 8 and 16 of a zeroed 24-byte cell, so each 32-bit gid lands in the low
    half of a zeroed word that `nb-cell-i64` reads whole; returns the cell),
    `nb-sys-drop-group` 119 (arity 0: the real gid through `nb-sys-getresgid`, passed as
    all three), `nb-sys-getpid` 39, `nb-sys-pidfd-userns` 16 (`PIDFD_GET_USER_NAMESPACE`,
    LXPIDFDH:29), `nb-sys-memfd-secret` 447 (flags 0), `nb-sys-openat2-path` 437
    (`O_PATH|O_NOFOLLOW|O_CLOEXEC`, `RESOLVE_NO_SYMLINKS|RESOLVE_NO_MAGICLINKS`). Each
    crossing on `nb-sys-fstat-ino`'s form (`sys.chiral:697-721`). No id is packed into a
    narrower field, since a truncated uid could read as 0; a 32-bit cell read beside
    `nb-cell-i64` is added if the step finds none.
  - `seal-safe-crossings`, `seal-safe-rows` and `launch-rows` (`nb-sys-openat2-path`,
    `nb-sys-fstat-own`, `nb-sys-getresgid`, `nb-sys-close`, `nb-sys-execveat`,
    `nb-sys-write`, `nb-sys-exit-group`) as `(List Str)` beside `linux-syscalls`, holding
    names only, with §2's classification as one comment line per entry.
  - `nb-seal` (2 parameters, the admission flags), PG6 steps 0, 0b, 0c, 1, 1b, 2, 3, 4 in
    that order (design `:558-637`), each failure writing one line naming its step to fd 2
    and exiting with §2's code, never falling through. Step 0b's predicate: regular file,
    uid 0, `mode & 07777 == 0710`, gid equal to the effective gid and different from the
    real gid. Step 4 maps through `nb-sys-mmap` with address 0, one page, `PROT_READ|
    PROT_WRITE`, `MAP_SHARED` fixed in the routine.
  - `seal-lib`, the list of `nb-seal` and the nine seal crossings, defined in `sys.chiral`
    and not in `sys-lib`. Nothing links it yet, so no image changes.
- **Phase 158 rows landing here,** on the probe: the probe emits images composed as
  `emit-elf-m` composes them, `seal-lib` appended, `ck-tiprog` run over each (the
  `prog/e266-tail-stack.prog:212` precedent), entry `probe-main` calling `nb-seal` with
  fixed flags, then writing `SEALED` and sleeping on `nb-sys-nanosleep`. Rows X1, X2, X3,
  X4, X5, X6, X7, X8 (its `starting-party` half), X9, X11 and X13 on the probe (§4), and
  R1, the code census.
- **Mutants:** one per seal step, each a copy of `nb-seal` under `samples/e360/` with
  that step removed, linked by the probe in place of `seal-lib`'s (no compiler rebuild),
  each reddening its row; R1's, a copy reusing 80 for two causes.
- **Size:** L. Rows and lists 50; ten crossings 150 (`E257`'s at 15 each); `nb-seal` 360;
  the probe 120; the front end's rows and host checks 180; `observe.py` 60; mutant copies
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
  canonical image (flags 0, 0) as the installed image; X8's first half and X9 move to run
  through and beside the launcher.
- **Mutants:** C6 and C7 as compiler mutants (`pg-launch-path` removed; the emitter
  calling `nb-sys-execve` by path, with `pg-launch-offender` intact to refuse it); each
  `nb-launch` check removed in a copy linked by a launcher probe, reddening V1, V2, V4,
  V5 and X10.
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
    types them (`:453-457`); the five sites take the field.
  - PG2: `placement-manifest : (List Profile) -> PlaceDecl`, per axis the strongest stated
    value, admissions intersected between `sealed` values, `(place-decl none none)` for
    no profile; `ca-round` passes `(placement-manifest (sig-profiles sig))` to
    `emit-elf-p`.
  - PG5: `emit-elf-p nfns lits entry ports place`; `emit-elf-m` passes
    `(place-decl none none)`. Under a sealed meet (stated, or defaulted at step 4) it
    appends `seal-lib` and `seal-entry` (arity 1: two constants from the meet's
    admissions, `ti-call` to `nb-seal`, `ti-call` to the entry on its parameter, `ti-ret`
    of that result) and hands `seal-entry` to `arity-offender`, `tail-areas` and the
    stub. Then `pg-entry-offender` (PG5 (b)), reading the meet independently of the
    builder, and `pg-relax-offender` (PG5 (c)), the walk of §2 over both lists, naming
    the crossing, or the row and its number. Under `(observer open)`, or no requirement,
    the image is built as today.
  - `lower.md`: the program grain's paragraph, the clause, the meet, PG5, PG6 and PG8,
    the rung-1 limits of design §5c, cited to the design.
- **Phase 158 rows landing here:** P1 to P6, C2, C3, C4, C5, and X1 to X8, X11, X13 run
  again on compiled programs through the compiler (the probe's runs stay as the mutant
  legs' base).
- **Mutants:** compiler mutants in `mutant.sh`: each `mf-placement-*` refusal removed
  (P3 to P6); the meet taking the union of admissions (C5); `pg-entry-offender` removed
  with the emitter skipping the wrapper (C2); `pg-relax-offender` removed (C3);
  `seal-lib` linked whole (C4).
- **Size:** L. Clause 80, `Profile` and sites 10, meet 40, seam, wrapper and judges 120,
  `lower.md` 15; the gate 200.
- **Build rule:** applies. Every unprofiled source emits as before: `C1 == C2`; Phases 4,
  5, 98, `E334`'s phase and 131 green.

### Step 4: the census, `pg-mem` and the default (stops on step 3, `E336` steps 1 and 7)

- **Target:** `compile-emit.chiral` (`emit-elf-p`); the executed fixtures holding a
  hand-set label (at least `tools/test/samples/e336/zero-exec.prog` and
  `signal-probe.prog`, the rest found by a grep at the step's `HEAD` for an `NFn` with a
  non-empty `secret` field emitted and run, each named in the commit); `lower.md`.
- **Change:** PG3: `sec-census` over the label map `emit-elf-p` already builds, giving
  `secret` (any def's L non-empty) and `mem` (the first def carrying `rung-mem`). The
  meet's unstated axes default from `secret` (design `:475-484`). PG4: under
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
- **Change:** C8: a source whose def carries `K68`'s label, with no profile, compiles to a
  sealed image, and under `(secrets registers)` with a `mem` label is refused `pg-mem`.
- **Size:** S, 20 lines.
- **Build rule:** gate only.

## 4. Conformance gate

- **Named phase:** Phase 158, `run_phase 158 "a program states where its secrets may live
  and who may watch it; a sealed image enters only through its launcher (E360)"
  placement.sh`. Its front end runs as root, installs under `/var/lib/chirality-e360-<pid>/`
  (`root:root` 0755, the image `root:4242` 0710, the launcher `root:4242` 2755), starts
  every subject and every same-uid observer at uid 65534 through `setpriv
  --reuid=65534 --regid=65534 --clear-groups --inh-caps=-all --bounding-set=-all
  /bin/sh -c 'exec …'`, and host-stops (exit 99, `HOST: not run for a host reason: …`)
  when not root, below 6.11, without `memfd_secret`, without `python3`, or with 4242 in
  `/etc/group` or a subgid range.
- **Baseline:** Phase 158 absent. No `placement` clause parses (`parse.chiral:959-962`
  refuses it `mf-clause-unknown`); no image seals; no launcher exists.
- **Rows** (design §6, `:872-937`, carried with the constraints of §2):
  - **P1 to P6**, the clause in `profile-target.sh`'s pattern: both axes, one, either
    order, one and two admissions accepted (P1, P2); `mf-placement-shape` (with `admit`
    under `open`), `-axis`, `-value`, `-repeat` (with a second clause) refused, each by
    its own message (P3 to P6).
  - **C1** (a) a hand-set `rung-mem` label refused `pg-mem` under the default, (b) under
    `(secrets registers)`, (c) admitted under `(secrets memory)`; (d) the default seals a
    labelled image. **C2** the emitter mutated to skip the wrapper, refused
    `pg-unsealed`. **C3** (a) a fixture registry and crossing table carrying a `setuid`
    crossing called under `(observer sealed)`, refused `pg-relax` naming it; (b) the
    `mmap` crossing under `(observer sealed)` refused naming `mmap`, and the same source
    under `(observer open)` compiles. **C4** a source with no profile and no label, its
    image `cmp`-equal (after a non-empty check) to the step's base compiler's. **C5** two
    profiles admitting `namespace-owner` and `starting-party` respectively build an image
    that, installed readable and run directly, exits `seal-window` 80. **C6** a path with
    `..` refused `pg-launch-path`. **C7** the launcher emitter mutated to call
    `nb-sys-execve` by path, refused `pg-launch`. **C8** at step 5.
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
  - **R1**, the code census: the thirteen codes are distinct, lie in 80 to 92, and no
    other constant reaching an exit under `lib/` takes one.
  - **A1**, the build: `C1 == C2` at each step.
- **Mutants, every one run:** listed per step in §3. The seal and launcher mutants are
  copies linked by the probes, so each costs an emit, not a compiler build; the P and C
  mutants are compiler mutants in `tools/test/mutant.sh`, about eighteen, sized at step 0.
  Each mutant's red set is pinned in the front end, as `profile-target.sh` pins its own
  (`:214-230`).
- **Expected:** after step 1, Phase 158 green on the probe rows and R1; after each later
  step, green with that step's rows added; Phases 4, 5, 25, 98, `E334`'s and 131 green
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
  - The SPEC audit weighs §2's two-list form of PG5 (c) and PG6 step 4's fixed `mmap`
    against a `revisit` of `docs/arcs/parts/lowering-and-emit-LE58.md`; if it holds,
    design PG5 (c) and PG6 step 4 take a note.
  - Archive probes m1 to m4 (`sgid/` in this session's scratchpad) beside the design's,
    under `records/probes/`.
  - Research: OpenSSH's `sandbox-seccomp-filter.c` argument masks on `mmap` and
    `mprotect`, pinned, for §2's prior art.
  - The design's own residue stands (design §7): the eight `bug-classes` entries, the
    `doc-audit`s of [[banks/attack-position]] Shard 10, [[banks/register-placement]] Shard
    6 and [[banks/profile]] `:319-323`, the `FD` row on the hibernation image and the
    blocked mask.
- **Follow-on:** `E330`, `E301`, `E334`, `E336` built, in that order of need (§2); then
  `O15` consumes `bin/chirality launcher`.
- **Related:** [[arcs/lowering-and-emit-arc]] (`LE58`, `LE66`, `LE56`), `E330`, `E301`,
  `E334`, `E336`, `E257`, `E261`, `E263`, `E266`; [[arcs/crypto-primitives-arc]] `K68`;
  [[arcs/ownership-and-trust-arc]] `O14`, `O15`, `O16`; [[arcs/key-custody-arc]] `KC62`,
  `KC75`, `KC89`, `KC95`; [[arcs/unknown-program-arc]] `UP24`;
  [[decisions/decision-seal-entry-window]], [[decisions/decision-seal-user-namespace]],
  [[decisions/decision-seal-pid-namespace]], [[decisions/decision-profiles]];
  [[banks/profile]], [[banks/attack-position]]; `records/author-calls.md:769`, `:776`,
  `:789`, `:790`, `:792`; FD-207, FD-208, FD-211, FD-215.
