---
row: lowering-and-emit/LE58
arc: lowering-and-emit
title: the program grain of `records/author-calls.md:769`: a profile states its placement requirement at the entry, and the image's composed placement facts are checked against it at emit, beside the value grain `LE55` (`E336`), the function grain `LE54` (`E334`) and the block grain `LE56`. The paths the value grain cannot see (a core dump, a tracer, the ptrace-gated proc files, swap, a hibernation image, the kernel's register save area) are each refused, declared or named as a limit at their rung. **Blocking condition**: `LE54`, `LE55` designed
kind: law
origin: new
req: 4, 6
status: draft
updated: 2026-11-18
---

# lowering-and-emit/LE58: the program grain, a profile's placement requirement checked at the entry

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

Measured at `HEAD` `b999cb04`, 2026-11-18. Paths are cited under
`lib/lowering/tal/`; `E330` moves them to `lib/lowering/lower/` and the level
is named chirality lower (`records/author-calls.md:782`). `LE56`'s design is
under audit and is cited read-only. The roster row reads `designed`
(`docs/arcs/lowering-and-emit-arc.md:699`). Probes ran on this sandbox's
kernel, Linux 6.12.109, with `suid_dumpable` 0, `core_pattern` `core`,
`perf_event_paranoid` 2, `RLIMIT_MEMLOCK` 8 MiB and no Yama; their sources sit
in the session scratchpad under `le58/` (`probe.c`, `core.c`, `fork.c`,
`ms.c`) for the session to archive under `records/probes/`.

## 1. The obligation

- **The row:** a program states, at the profile that composes it, what
  placement it requires of its secrets, and the compile refuses an image
  whose composed placement facts do not meet it. Two things are stated. Where
  a secret may reside: in registers alone, or in memory as well, the program
  level of `E336`'s `reg` and `mem` rungs. Who may observe the process image
  from outside: nobody short of the OS, or an observer the profile admits.
  The requirement reads the facts the three finer grains export; the one
  piece of code it adds to an image is the seal routine the entry runs
  before the program's first instruction, present only where the
  requirement asks for it. Every path by which a register or a page of the
  process reaches an observer outside it is disposed: refused at compile or
  at entry, admitted by a stated declaration, or named as a limit at its
  rung. `records/author-calls.md:769` names this grain ("a program (the
  profile states its requirement at the entry)"); `:776` asks that nothing be
  left uncovered, and `LE55`'s §5c sends the dump and attach paths here
  (`docs/arcs/parts/lowering-and-emit-LE55.md:459`, `:621-625`).
- **Serves:** requirement 4 of [[arcs/lowering-and-emit-arc]], "Every state
  claim over one of this arc's elements names code that says what the claim
  says": `:769` claims four grains composing through types, and the program
  grain has no code. Requirement 6, "What the emitter decided is read by a
  second instrument that a phase reaches": the judge of §5b reads the placed
  image and its entry after the emitter built them.
- **Goal:** [[goals/self-hosting]] condition 5, through the arc. The
  guarantee serves [[goals/key-custody]] through `KC95`'s ladder and
  [[goals/enforcement]].

## 2. What the tree holds

- **Bank:** [[banks/profile]] is the concept's bank. A profile is a name, a
  manifest, a frozen port set and a target, with two optional clauses,
  `(memory …)` and `(total)` (`docs/banks/profile.md:28-40`). Shard F, the
  `(total)` clause, is the precedent for a demand judged over the closed
  composite (`:175-191`). Shard D, conformance by subtyping, has no live
  referent (`:146-157`). The bank's Shard B says the use-site half of the port
  check "has **no live referent**" (`:112`); that is stale since `E261` built
  `port-gate` (`lib/typing/port-gate.chiral:1`, called at
  `lib/lowering/compile-front.chiral:525-527`), owed to a `doc-audit` (§7).
  No bank holds register placement (`LE55.md` §2), and
  [[banks/attack-position]] has no shard for the position this row takes, the
  process image read from outside (§5f).

### The profile carrier

| what exists | where | rung | reached by |
|---|---|---|---|
| the form `(profile name (ports p...) (target t) [(memory d)] [(total)])` | `lib/surface/parse.chiral:822` | IMPLEMENTED | every load |
| the clause whitelist: `ports`, `target`, `memory`, `total`; any other head refused as `mf-clause-unknown` | `lib/surface/parse.chiral:959-962`, `:976-977` | ENFORCED (`tools/test/profile-target.sh`) | every load |
| `Profile := (mk-profile name ports target memory total)` | `lib/typing/kernel.chiral:69-70` | IMPLEMENTED | five match sites: `kernel.chiral:273`, `port-gate.chiral:91`, `totality-check.chiral:134`, `compile-front.chiral:432`, the constructor at `parse.chiral:1089` |
| `(memory d)` read by `mf-memory-of`, `linear` or `region`, else `mf-memory-unknown` | `lib/surface/parse.chiral:1043-1059` | ENFORCED | stored, read by nothing downstream |
| `(total)` read by `mf-has-total`; `tot-gate` demands it over the loaded composite, and a source with no `(total)` profile pays nothing | `lib/surface/parse.chiral:1060-1062`, `lib/typing/totality-check.chiral:152-153`, `lib/lowering/compile-front.chiral:496-503` | ENFORCED | `front-load` (`compile-front.chiral:517-527`) |
| several profiles meet at their intersection, so a second declaration can only narrow; no profile means no narrowing at that layer, with the registry's default deny still governing | `lib/lowering/compile-front.chiral:413-423` | IMPLEMENTED | `ports-manifest`, passed to emit at `:491` |
| H7 at emit: every `ti-sys` in the whole image names a registered function with its number, default deny by absence; H8: the object program's crossings lie inside the profile's port set, the byte runtime's arena machinery exempt as substrate | `lib/lowering/compile-emit.chiral:193-206`, `:215-222` | ENFORCED | every emit |
| the three classes of whole-assembly property: signature-compositional by subtyping; node-local at single-node stage time, "the only place a *closed* composite exists", where `(total)` sits; a named gap | `docs/decisions/decision-profiles.md:102-111` | settled | |
| the canonical profile is the most hardened: "A person who configures nothing gets the strongest handling" | `docs/decisions/decision-ceremony.md:64-66` | settled | no canonical profile object exists in `lib/` |
| a permission a permissive profile grants "is still a port in the type, flipped from loud opt in to quiet default" | `docs/decisions/decision-profiles.md:42-45` | settled | |

No clause names placement: `placement` is refused today by the whitelist at
`parse.chiral:959-962`.

### What the finer grains export to this one

| grain | the fact it hands up | where | rung |
|---|---|---|---|
| value, `E336` | `sec-census`, per def: whether its labelled set L is non-empty and whether any `rung-mem` label appears, "the export §5d row 11 sends to `LE58`" | `docs/elements/specs/E336-secret-stays-registers-leaves-none-SPEC.md:369-371`, `:519-520` | DESIGNED (`E336` SPEC `audited`) |
| value, `E336` | a labelled def has no fallback from `rd-packed` (V7), so every def holding a secret passes through the census | `LE55.md:372`, `docs/elements/specs/E301-rd-packed-SPEC.md:443-449` | DESIGNED |
| value, `E336` | no secret live across a hand call, `fork` included (V3); none live across a duplicating syscall (V4); dirty registers zeroed at every call, syscall and return (V5) | `LE55.md:300-311`, `:312-325`, `:326` | DESIGNED |
| value, `E336` | the rung-1 table: a core dump or a debugger reading registers "does not hold; disabling dumps and attach at the entry is a program-grain requirement, `LE58`'s" | `LE55.md:459` | DESIGNED |
| function, `E334` | C5: the entry def is `cv-own`, the stub calling it under that record and reading `rax` alone; C4 binds a tail call to the caller's record | `docs/arcs/parts/lowering-and-emit-LE54.md:358-362`, `:354-357` | DESIGNED (`E334` SPEC) |
| function, `E334` | question 8: "the entry's record and the composed `kept` sets are what a profile's requirement would read", deferred here | `LE54.md:411` | DESIGNED |
| block, `LE56` | a block's `i-sys` meets its registry row at admission (B4); a block's labelled registers meet `E336`'s walk, so blocks report through the same census (question 11); whether library blocks reach the allocator is its NEEDS-AUTHOR question 5 | `docs/arcs/parts/lowering-and-emit-LE56.md:412`, `:369`, `:363` | designed, under audit |

### The entry and the registry

| what exists | where | rung |
|---|---|---|
| the entry stub, 224 bytes of fixed machine code prepended by emit: mmap the 64 GiB arena reservation, mprotect a 256 KiB prefix, store the four arena cells, call the entry, `exit_group` its result; on failure write "can't allocate arena" and exit 1. Its four syscalls are raw bytes outside H7's `ti-sys` scan | `lib/lowering/compile-emit.chiral:22-133`, `:139` | IMPLEMENTED |
| the Linux registry: one number per registered function, Linux numbers in this file alone so a rung-2 backend replaces it | `lib/lowering/tal/target-linux.manifest:1-8` | ENFORCED (H7) |
| registered and relevant: `nb-sys-send-fd` 46 (`:40`), `nb-sys-execveat` 322 (`:45`), `nb-sys-fork` 57 (`:52`), `nb-sys-execve` 59 (`:55`); absent: `prctl` 157, `ptrace` 101, every `set*id` call, `mlock` and `mlockall`, `memfd_secret` 447 | `target-linux.manifest` | measured by reading every `sys-row` |
| the one signal crossing writes `sa_flags` zero, so no handler frame is ever written | `lib/lowering/tal/sys.chiral:728`; `LE55.md` §2 | IMPLEMENTED |
| an instrument that traces chirality binaries: `step-count.py` single-steps an emitted ELF under ptrace, the child calling `PTRACE_TRACEME` and the parent reading registers with `PTRACE_GETREGS` | `tools/bench/step-count.py:7`, `:62`, `:141` | a live tool |

### The paths, measured on this kernel

| probe | result |
|---|---|
| p1: a sibling at the same uid, target dumpable 1 | `PTRACE_ATTACH`, open of `/proc/<pid>/mem`, `process_vm_readv` and open of `/proc/<pid>/syscall` all succeed |
| p2: the same, after the target calls `prctl(PR_SET_DUMPABLE, 0)` | all four refused: EPERM, EACCES, EPERM, EACCES |
| p3: a tracer seized before that `prctl` | `TracerPid` reads 4 before and 4 after: the attachment survives the call |
| p4: `SIGQUIT` with `RLIMIT_CORE` unlimited | dumpable 1 writes a core and sets `WCOREDUMP`; dumpable 0 writes none |
| p5: dumpable across `fork` and `execve` | the child of a dumpable-0 process reads 0; after `execve` it reads 1 |
| p6: locking the arena as the stub lays it out | `mlockall(MCL_CURRENT\|MCL_FUTURE)` fails ENOMEM under the 64 GiB reservation; `MCL_FUTURE` alone succeeds and leaves the arena's growth by mprotect unlocked (`VmLck` 132 kB after 16 MiB grown and touched); `mlock` of a 16 MiB prefix fails ENOMEM, of 4 MiB succeeds |
| p7: `memfd_secret(0)` at uid 65534 | succeeds; hibernation itself cannot run in this VM (`/sys/power/state` absent) |

What the kernel documents for these paths, fetched 2026-11-18 from the
man-pages tree at git.kernel.org into the session scratchpad, **unpinned and
owed to an `FD` row** (§7), except where a pin is named:

- the ptrace access check denies a caller without `CAP_SYS_PTRACE` when the
  target's dumpable attribute is not 1 (`TRCPTRACE:2685-2693`, pinned under
  FD-169, `records/findings.md:5429`); it governs opening `/proc/<pid>` files
  (`:2640-2648`), and a caller in the target's own thread group always passes
  (`:2649-2650`); Yama narrows it further where configured (`:2742`).
- `PR_SET_DUMPABLE`: 0 or 1; reset to `suid_dumpable` when the effective or
  filesystem ids change or a set-id or file-capability program is executed;
  a process that is not dumpable cannot be attached (`PR_SET_DUMPABLE.2const`,
  lines 22-66).
- `suid_dumpable` 2 dumps a non-dumpable process "readable by root only"
  (`proc_sys_fs.5`, lines 436-439); `RLIMIT_CORE` "will be ignored if the
  system is configured to pipe core dumps to a program" (`core.5`, lines
  76-77).
- `/proc/<pid>/mem` and `/proc/<pid>/syscall` take a
  `PTRACE_MODE_ATTACH_FSCREDS` check (`proc_pid_mem.5`, 19-21;
  `proc_pid_syscall.5`, 53-55); `/proc/<pid>/syscall` exposes all six
  argument registers, the stack pointer and the program counter (39-43);
  `process_vm_readv` takes `PTRACE_MODE_ATTACH_REALCREDS`
  (`process_vm_readv.2`, 183).
- `perf_event_open` on a pid takes `CAP_PERFMON` or a
  `PTRACE_MODE_READ_REALCREDS` check (`perf_event_open.2`, 103-111);
  sampling every process on a CPU needs `CAP_PERFMON`, `CAP_SYS_ADMIN` or
  `perf_event_paranoid` below 1 (89-98); the file's existence is the
  official test for perf support (3629).
- suspend "will save a copy of the system's RAM to disk, regardless of memory
  locks" (`mlock.2`, 369-371); locks are not inherited across `fork` (386-387).
- `memfd_secret` pages are locked and kept out of swap, "and hibernation is
  inhibited for as long as any `memfd_secret()` descriptions exist"
  (`memfd_secret.2`, 88-93); Linux 5.14, disabled by default before 6.5
  (139-143).

From pinned rows: the kernel saves every general register into `pt_regs` at
each entry (FD-190, `records/findings.md:5811`); an NMI and an SMI save
registers whatever the interrupt flag says, and a crash dump stops every core
by NMI and copies its frame (FD-131 (a) and §2, `:4340`); Mimosa names "swap,
core dump, hibernation and crash" as the passive routes (FD-131 §1);
TRESOR patched `ptrace` to guard its registers (FD-191, `:5820`).

### Prior art

- OpenSSH's `ssh-agent` calls `platform_disable_tracing(0)` at start
  (`ssh-agent.c:2356`), which is `prctl(PR_SET_DUMPABLE, 0)` on Linux,
  `procctl(PROC_TRACE_CTL)` on FreeBSD and `PT_DENY_ATTACH` on macOS, fatal
  only when `strict` (`platform-tracing.c:42-71`). It does not look for a
  tracer already attached.
- GnuPG's `disable_core_dumps` sets `RLIMIT_CORE` to 0 (`common/sysutils.c:162-174`),
  which a piped `core_pattern` ignores (`core.5`, 76-77).
- Jasmin zeroizes at an export function's exit and has no process grain
  (FD-202, `records/findings.md:5961`); TRESOR and Mimosa work at ring 0
  (FD-131, FD-191).
- Both sources were fetched from GitHub's raw view into the scratchpad,
  unpinned, owed (§7). Query run against FD-131, FD-169, FD-175, FD-190,
  FD-191 and FD-202 for a published program that refuses to run when a
  tracer is already attached after it makes itself undumpable, or that
  inhibits hibernation for its lifetime: NOT FOUND, so §5b's PG6 has no
  precedent beyond its parts.

**Ledger rung:** [[status-ledger]] names secret custody "type-level"
(`docs/definitions/status-ledger.md:253`) and holds no program-placement row.
On the four rungs this grain is absent.

## 3. The delta

Subtracting §2:

1. **No carrier.** No profile clause states placement; `placement` is an
   unknown clause today (`parse.chiral:959-962`).
2. **No composition.** `sec-census` is specced to export per-def facts
   (`E336` SPEC:369-371) and nothing reads it. No step joins it over the
   image, and nothing decides what the requirement is when no profile states
   one.
3. **No seal.** Nothing makes a process undumpable, checks for a tracer,
   reads the host's perf setting or inhibits hibernation; the registry holds
   none of the crossings that would (`target-linux.manifest`), and the stub's
   bytes are outside the registry's scan.
4. **No guard against undoing it.** A future registry row for `prctl`, a
   `set*id` call or `ptrace` would let a program relax a seal silently.
5. **No disposition** of the paths the value grain sends here: dumps, attach,
   the proc files, swap, hibernation, the kernel's save area, the host's perf
   sampling, an already-attached tracer.

**Verdict:** a real delta.

## 4. The shapes

Two forks: where the requirement is stated, and how the seal reaches the
process.

### Where the requirement is stated

#### Shape A: a placement clause on the profile, judged at emit over the closed image

- **Form:** `(placement (secrets registers|memory) (observer sealed|open))` beside
  `(memory …)` and `(total)`, stored on `Profile`, projected through the
  front half as the ports are, judged at emit against the image's census.
  Class 2 of `decision-profiles.md:105-108`, the place `(total)` sits.
- **Costs:** a clause parser, one `Profile` field across five match sites, a
  projection, a judge at emit.
- **Forbids:** an image whose facts fall short of what any of its profiles
  states. It requires nothing of the target or of conformance.

#### Shape B: a requirement row in the target, discharged by conformance

- **Form:** the target's `(require …)` rows gain placement atoms, and the
  composite's placement is checked against them by `subtype`, class 1.
- **Costs:** conformance has no live referent (`docs/banks/profile.md:146-157`),
  so this builds whole-assembly conformance first; and the facts are not in
  upper types: per-def residency and the entry live in the lowered image, and
  `LE54` found that a convention on the upper arrow constrains nothing
  (`LE54.md` §5.3 row 4). An upper spelling of placement would have no
  consumer.
- **Forbids:** the same images as A, a year of conformance later.

#### Shape C: no statement, derived from labels

- **Form:** any image holding a secret is sealed and held to registers alone;
  no profile can say otherwise.
- **Costs:** smallest.
- **Forbids:** every observer, the tree's own included: a sealed binary
  refuses `step-count.py`'s `PTRACE_TRACEME` start (`tools/bench/step-count.py:62`),
  and a debugging build of a labelled program cannot be traced. It fails the
  row, which has the profile state the requirement.

### How the seal reaches the process

#### M1: seal bytes in the entry stub

- **Form:** a second stub variant with the seal's syscalls inline.
- **Costs:** raw bytes outside H7's scan and outside every judge
  (`compile-emit.chiral:22-133`); the stub's length moves with the variant;
  a requirement clause would toggle code paths in one artifact, the thing
  [[banks/profile]] says a profile is not (`docs/banks/profile.md:58-63`).
- **Forbids:** nothing M2 does not.

#### M2: a registered seal routine, run first by a generated entry wrapper

- **Form:** `nb-seal`, a hand function in `sys.chiral` built from registered
  crossings, and a wrapper label `seal-entry` whose code calls `nb-seal` and
  tail-calls the program's entry. Under a sealed requirement the image's
  entry is the wrapper; the stub is unchanged. The seal is a module the
  requirement selects, which is what a profile does
  (`docs/decisions/decision-profiles.md` §"The decision"), and the judge
  reads the wrapper as lower-level code.
- **Costs:** one hand function, two registry rows, a generated `TIFn`.
- **Forbids:** any program instruction before the seal, since the wrapper is
  the entry the stub calls.

#### M3: the program calls a seal crossing itself, checked first

- **Form:** `main`'s first effect is a `seal` crossing, and the judge checks
  that it is first.
- **Costs:** every sealed program writes it; the crossing is charged to the
  port set under H8 (`compile-emit.chiral:202-206`); "first" is fragile across
  the passes that reorder pure code.
- **Forbids:** less than M2: pure code on a secret can run before the
  crossing, inside a tracer's view.

## 5. The call

- **Chosen:** Shape A with M2. A states the requirement where `(total)`
  already states one, judged where the composite is closed
  (`decision-profiles.md:105-108`), and reads the facts the finer grains
  export. B waits on conformance and wants an upper spelling with no
  consumer. C removes the declared stance the row and `:769` need for
  measurement and debugging. M2 puts the seal before the program's first
  instruction as checked lower-level code under H7, where M1 hides it in
  bytes no judge reads and M3 lets code run before it. `:769` refused a
  `(regs …)` knob, a clause that selects how code is generated; this clause
  selects no discipline and no pass: it states a requirement the judge
  checks, and the one module it adds is the seal its own requirement names.

### 5a. The clause, specified

```
(placement (secrets registers)   ; or memory
           (observer sealed))    ; or open
```

- Each axis appears at most once, in either order, and either may be
  omitted. Refusals at parse, each with its own message beside
  `mf-memory-unknown`: `mf-placement-shape`, `mf-placement-axis` (an unknown
  axis), `mf-placement-value` (an unknown value), `mf-placement-repeat`.
- `Profile` gains `(placement PlaceDecl)`, with
  `PlaceDecl := (place-decl (secrets (Maybe SecAx)) (observer (Maybe ObsAx)))`,
  `SecAx := sx-registers | sx-memory`, `ObsAx := ob-sealed | ob-open`.
- **The meet, over every profile in the source:** per axis, the strongest
  value any profile states, `registers` over `memory` and `sealed` over
  `open`, which is `compile-front.chiral:413-418`'s narrowing.
- **The default, for an axis no profile states:** the strongest value when
  the image holds a secret (PG3's census), and no requirement when it holds
  none. A source with no profile and no label emits today's bytes.
- `memory` and `open` are declarations: a profile writes them to admit what
  the canonical requirement refuses, the loud opt-in of
  `decision-profiles.md:42-45`. Each is admitted, visible in the source that
  composes the program.

### 5b. The obligations, PG1 to PG7

Named PG to stay clear of `E301`'s O, `E334`'s C, `E336`'s V and `LE56`'s B
and J.

- **PG1, the clause.** §5a, at parse, through `handle-profile-body`
  (`parse.chiral:1064-1092`) and the whitelist (`:959-962`).
- **PG2, the projection.** `placement-manifest`, the meet of §5a over
  `sig-profiles`, built in the front half beside `ports-manifest`
  (`compile-front.chiral:431-439`) and carried to emit as the ports are
  (`:491`).
- **PG3, the census.** At emit, after placement, `sec-census` over every def
  the allocator placed gives the image's summary: `secret`, true when any
  def's L is non-empty, and `mem`, the first def carrying a `rung-mem` label.
  A def off the allocator holds no label, since `E336`'s V7 refuses a
  labelled def on any other discipline; a hand or library block holding a
  secret is on the allocator under `LE56`'s question 11 and reports through
  the census, and off it V3 refuses every labelled argument into it. The
  requirement takes its defaults from `secret` (§5a).
- **PG4, secrets in registers.** Under `(secrets registers)`, `mem` is
  empty, else the compile is refused with `pg-mem`, naming the def and the
  binder.
- **PG5, the sealed entry.** Under `(observer sealed)`:
  - (a) emit builds `seal-entry`, a `TIFn` at `cv-own` of arity one whose
    code is `ti-call nb-seal` and a tail call to the program's entry, and
    makes it the image's entry label; the stub is unchanged, and `E334`'s C4
    and C5 and `E263`'s rule 5 hold for it as for any entry;
  - (b) the judge refuses an image under a sealed requirement whose entry
    label is not `seal-entry`, or whose `seal-entry` code is other than that
    call and tail call (`pg-unsealed`);
  - (c) the judge refuses an image holding a registry row from the relaxing
    set, or a call to `nb-sys-prctl` from any function but `nb-seal`
    (`pg-relax`, naming the row or the caller). The relaxing set, Linux
    numbers kept in `target-linux.manifest` beside the rows so the trusted
    mechanism stays number-free (`:1-8`): `ptrace` 101, since
    `PTRACE_TRACEME` hands the parent an attachment; `prctl` 157 outside
    `nb-seal`; and `setuid` 105, `setgid` 106, `setreuid` 113, `setregid`
    114, `setresuid` 117, `setresgid` 119, `setfsuid` 122, `setfsgid` 123,
    each of which resets dumpable to `suid_dumpable` (`PR_SET_DUMPABLE.2const`,
    35-45). None is registered today, so (c) passes every current image and
    stands guard over the registry's next row.
- **PG6, the seal routine.** `nb-seal`, a hand function in `sys.chiral` until
  `LE56`'s blocks type it, then a block at `(cat B) (alt lower)`. It runs on
  the arena the stub initialized, calls only registered crossings, and in
  this order:
  1. `prctl(PR_SET_DUMPABLE, 0)` through a new `nb-sys-prctl`, registry row
     157. Failure exits `seal-dumpable`.
  2. read `/proc/self/status` through `nb-sys-open-ro`, `nb-sys-read` and
     `nb-sys-close`, and parse `TracerPid`. An open that fails exits
     `seal-proc`; a nonzero value exits `seal-traced`. Step 1 comes first,
     so a tracer can attach only before the read that finds it (p2, p3).
  3. read `/proc/sys/kernel/perf_event_paranoid`; an absent file means no
     perf support (`perf_event_open.2`, 3629) and passes; a value below 1
     exits `seal-perf`.
  4. `memfd_secret(0)` through a new `nb-sys-memfd-secret`, registry row 447,
     then `nb-sys-ftruncate` to one page, `nb-sys-mmap` it shared, and
     `nb-sys-close` the descriptor. The mapping keeps the description alive
     for the life of the process and of every forked child, which inhibits
     hibernation (`memfd_secret.2`, 88-93), and no descriptor number exists
     for the program to close. Failure exits `seal-hibernate`.
  Each exit writes one line to fd 2 naming the step and calls
  `nb-sys-exit-group` with a code distinct from every code the stub, the
  runtime and the arena already use, each meaning one cause, chosen at SPEC
  against [[banks/attack-position]] Shard 7's unique-code rule. The routine
  returns 0 on success, and the wrapper discards it.
- **PG7, what crosses a process boundary later.** A forked child inherits
  dumpable 0 (p5) and the secretmem mapping, so the seal holds in it; a
  secret is never live across the `fork` call (`E336` V3). After `execve`
  the new image is dumpable (p5) and holds none of the old pages; `E336`'s
  V3 and V5 leave no secret in a register across the hand `nb-sys-execve`
  call. Neither needs a rule here.

### 5c. Every path, disposed

At trust rung 1 the kernel and root are trusted with the secret root
(`docs/definitions/trust-boundary.md:123-129`); rung 2 is chirality on metal
(`:131-135`). "Sealed" and "registers" are the canonical values; the last
column names what a profile's declaration changes.

| path | rung 1, canonical | rung 2 | under a declaration |
|---|---|---|---|
| a core dump on a fatal signal, one any same-uid sender raises included: every page and the registers | refused: dumpable 0 writes no core (PG6 step 1, p4). Residue: `suid_dumpable` 2 writes a dump readable by root alone (`proc_sys_fs.5`, 436-439), a limit, root being trusted at rung 1 | `KC62`'s register root (`docs/arcs/key-custody-arc.md:343`) | `open`: a core is written as the host's settings say |
| a debugger or tracer attaching after the entry | refused: the access check's step 4 (`TRCPTRACE:2685-2693`, p2) | the kernel is chirality's | `open`: admitted |
| a tracer present before the entry: started under one, or seized between `execve` and the seal | refused: PG6 step 2 exits `seal-traced` before the program's first instruction (p3) | | `open`: admitted, which `step-count.py` needs |
| `/proc/<pid>/mem`, `/proc/<pid>/syscall` and the other ptrace-gated proc files; `process_vm_readv`; `perf_event_open` on the pid | refused by the same check (p2; the man pages of §2) | | `open`: admitted |
| sampling every process on a CPU with registers, open to a user without `CAP_PERFMON` when `perf_event_paranoid` is below 1 | refused: PG6 step 3 exits `seal-perf` | | `open`: admitted |
| an observer holding `CAP_SYS_PTRACE`, `CAP_PERFMON` or root; a crash dump; `/proc/kcore` | limit: OS-trusted at rung 1 | ring 0 is chirality's; firmware and the die remain `KC95`'s | |
| swap: pages written to disk | `reg` words: none in any page (`E336` V2, `E301` O10). `mem` content: refused by PG4 | the same | `memory`: admitted; that content's custody is `key-custody/KC89`'s masked window (`key-custody-arc.md:615`); a locked arena is infeasible as the stub lays it out (p6) |
| a hibernation image: all RAM, each frozen task's kernel stack included, where that task's user registers sit by FD-190 (an inference across FD-190 and `mlock.2`, 369-371) | refused while the process lives: PG6 step 4 inhibits hibernation, and a kernel that refuses `memfd_secret` exits `seal-hibernate` | the same | `open`: a limit |
| the kernel's register save area at a syscall, an interrupt, an NMI or an SMI | limit: `E336` V5 zeroes the dead secrets before each syscall; an interrupt is unpredictable (FD-190, FD-131) | `ownership-and-trust/O14`'s critical sections, the NMI and SMI excepted (FD-131 (a)) | |
| a signal handler frame written to the user stack | holds: no handler is ever entered (`sys.chiral:728`, `LE55.md` §2) | | |
| a program that undoes its own seal: dumpable set back, credentials changed, `PTRACE_TRACEME` | refused at compile: PG5 (c) | | |
| a program that hands out its own memory: it opens `/proc/self/mem`, which its own thread group may (`TRCPTRACE:2649-2650`), and sends the descriptor (`nb-sys-send-fd`, `target-linux.manifest:40`) | `reg` words are in no page; `mem` content is refused by PG4. Limit: the descriptor is the program's own effect, inside its port set | | `memory`: the program's acknowledged disclosure |
| a host with no `/proc` | refused: PG6 step 2 exits `seal-proc`, failing closed | | `open`: runs |
| an observer of every CPU happening, registers included | limit, `key-custody/KC95` (`key-custody-arc.md:692`) | limit, `KC95` | |

Nothing reaches an observer silently: each row is a refusal, a stated
declaration or a named limit.

### 5d. The refusals

| reason | raised by | names |
|---|---|---|
| `mf-placement-shape`, `-axis`, `-value`, `-repeat` | PG1, at load | the profile and the clause |
| `pg-mem` | PG4, at emit | the def and the `mem` binder from the census |
| `pg-unsealed` | PG5 (b), at emit | the entry label found |
| `pg-relax` | PG5 (c), at emit | the registry row and its number, or the function calling `nb-sys-prctl` |
| `seal-dumpable`, `seal-proc`, `seal-traced`, `seal-perf`, `seal-hibernate` | PG6, at run, before the program's first instruction | the step, on fd 2, and an exit code per cause |

### 5e. Decisions

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Where the requirement is stated | RESOLVED: Shape A | class 2 of `decision-profiles.md:105-108`, `(total)`'s precedent; B waits on conformance (`docs/banks/profile.md:146-157`) |
| 2 | How the seal reaches the process | RESOLVED: M2 | the seal precedes the program's first instruction, under H7, as code a judge reads; a profile selects modules (`decision-profiles.md` §"The decision") |
| 3 | The vocabulary | RESOLVED: two axes, `secrets` and `observer`, two values each | the program level of `E336`'s `reg` and `mem` rungs (`LE55.md` §5d row 1), and the observer paths of §5c; "A requirement names the minimum rung per axis it needs" (`PRINCIPLES.md:194-196`) |
| 4 | The default where no profile states an axis | RESOLVED: the strongest value when the image holds a secret; none when it holds none | `docs/decisions/decision-ceremony.md:64-66`; no image changes until `crypto-primitives/K68` makes a label |
| 5 | Several profiles | RESOLVED: the strongest stated value per axis | `compile-front.chiral:413-418` |
| 6 | `open` or `memory` beside a secret | RESOLVED: admitted as declarations | `decision-profiles.md:42-45`; the stance measurement and debugging need (`step-count.py:62`) |
| 7 | A host with no `/proc` | RESOLVED: the seal fails closed | `decision-ceremony.md:64-66`; the tracer check has no other source; `open` is the declaration that runs there |
| 8 | A host whose `perf_event_paranoid` admits unprivileged CPU-wide sampling | RESOLVED: the seal refuses to run | such a sampler is an unprivileged observer of the registers, inside the rung-1 claim |
| 9 | Hibernation | RESOLVED: inhibited for the life of a sealed process through `memfd_secret`, failing closed on a kernel that refuses it | `decision-ceremony.md:64-66`. The cost lands on the host: it cannot hibernate while a sealed program runs, and a kernel before 6.5 without `secretmem.enable` cannot run one (`memfd_secret.2`, 139-143) |
| 10 | `mem` content in swap and hibernation under `memory` | DEFERRED(`key-custody/KC89`) | its masked window keeps memory content under a register-held keystream (`key-custody-arc.md:615`); p6 measures the lock infeasible as the arena stands |
| 11 | The kernel's register copy, the privileged observer, the full observer | DEFERRED(`ownership-and-trust/O14`, `key-custody/KC62`, `key-custody/KC95`) | rung 2 and the hardware observer are theirs (§5c) |
| 12 | What the entry's record and the composed `kept` sets give a requirement (`LE54.md:411`) | RESOLVED: nothing beyond C5 | C5 fixes the entry at `cv-own` (`LE54.md:358-362`); `kept` is internal to C3's composition, and no observer path of §5c reads it |
| 13 | A program nobody trusted (`records/author-calls.md:758`) | RESOLVED: the canonical requirement applies as to any program; the battery's own instruments that read registers run the program under a profile that declares `open` | the battery is `enforcement/N75` (`docs/arcs/enforcement-arc.md:1666`) realized by `unknown-program` (`docs/arcs/unknown-program-arc.md:153`, `:170`, `:173`); a battery gate that runs a sealed build and finds the seal holding is owed to that arc (§6) |
| 14 | The seal on a rung-2 target | DEFERRED(`key-custody/KC62`) | the routine is Linux's, homed with the registry its target replaces (`target-linux.manifest:1-8`) |
| 15 | Hand blocks holding secrets | RESOLVED: reported through the census | `LE56.md:369`; settled either way `LE56`'s question 5 is answered |

No question here is the author's alone.

### 5f. Position sweep: the process image read from outside

[[banks/attack-position]] has no shard for this position. The nearest are
Shard 7, the crossing (`docs/banks/attack-position.md:224-239`), and Shard
8, a program nobody trusted (`:142-173`). The table is assembled from the
pinned CWE view (`CVCWECSV`), FD-131, FD-169, FD-175, FD-190, FD-191, the
fetched man pages and probes p1 to p7, and is owed to the bank as a shard by
the session (§7).

| class | CWE (`CVCWECSV`) | today | held by |
|---|---|---|---|
| a core dump exposes registers and pages | 528 (`:450`) | dumpable 1, a core written (p4) | gate: PG6 step 1, row X3 with its mutant; root's dump under `suid_dumpable` 2 a limit |
| a debugger reads the registers and memory of a running process | 200 (`:174`), 668 (`:569`) | attach succeeds at the same uid (p1) | gate: PG6 step 1, row X1 |
| a tracer attached before the process protects itself | 668 (`:569`) | survives the `prctl` (p3) | gate: PG6 step 2, row X4 |
| a proc file or `process_vm_readv` reads another process's memory or registers | 200 (`:174`), 497 (`:427`) | open (p1) | gate: PG6 step 1, row X2 |
| a performance sampler reads user registers | 200 (`:174`) | per-pid by the access check; CPU-wide by `perf_event_paranoid` | gate: PG6 steps 1 and 3, row X6 |
| a secret stored in memory that is not locked, paged to swap | 591 (`:506`) | every vreg has a slot today (`lib/lowering/x64/mach.chiral:7-9`) | type: `E336` keeps `reg` words out of pages; gate: PG4 refuses `mem`; `KC89` under `memory` |
| a power-state transition writes RAM and registers to disk | 1272 (`:860`) | no inhibition | gate: PG6 step 4, row X5; a limit where the declaration is `open` |
| the kernel's register copy at an entry | 316 (`:275`) | FD-190 | limit at rung 1; `O14` at rung 2 |
| a process undoes its own protection by a credential or `prctl` call | 270 (`:232`) | no such crossing registered | gate: PG5 (c), row C3 |
| a process hands its own memory out by a descriptor | 669 (`:570`) | `nb-sys-send-fd` registered (`target-linux.manifest:40`) | type for `reg` words; PG4 for `mem`; limit for the program's own effect |
| one exit code carrying two causes | 393, 252 (Shard 7) | the stub exits 1 on arena failure (`compile-emit.chiral:22`) | gate: one code per seal cause, chosen at SPEC against the census Shard 7 asks for |
| a privileged observer, firmware, a probe on the die | 1300 (`:888`), 1191 (`:809`) | below the language | limit, `KC95` |
| the protection skipped on a host it cannot inspect | 276 (`:237`) | none | gate: PG6 fails closed, rows X4 and X7 |

Three classes here are absent from [[bug-classes]] by name: a tracer
attached before the process protects itself, a process undoing its own
protection, and a power-state transition writing a secret's registers to
disk. They are named for the register.

## 6. The mint packet

- **Elements:** one. The clause, the census join, the judge and the seal
  constrain each other: the default reads the census, PG5 reads the
  requirement the meet produced, and the seal is the module PG5 checks the
  entry runs.
- **Band:** `UNASSIGNED`. The arc holds no reserved block
  (`docs/arcs/lowering-and-emit-arc.md` frontmatter).
- **Catalog row:**
  `| E<NN> | **A program states where its secrets may live and who may watch it**: the program grain of placement. A profile clause (placement (secrets registers|memory) (observer sealed|open)) states the requirement; several profiles meet at the strongest; an axis no profile states takes the strongest value when the image holds a secret and none otherwise. At emit E336's sec-census is joined over the image: under registers a mem label anywhere is refused (pg-mem); under sealed the image's entry is a generated seal-entry calling nb-seal before the program's first instruction (pg-unsealed), and no registry row may relax the seal (ptrace, the set*id calls, prctl outside nb-seal; pg-relax). nb-seal makes the process undumpable, refuses to run under a tracer already attached, on a host whose perf_event_paranoid admits unprivileged CPU-wide sampling, or with /proc unreadable, and holds a memfd_secret page for its lifetime so the host cannot hibernate it; each failure exits with its own code. Every path from a process image to an outside observer is refused, declared, or named as a limit | law | Linux's ptrace access mode check and PR_SET_DUMPABLE (TRCPTRACE, FD-169); OpenSSH's platform_disable_tracing; GnuPG's disable_core_dumps; memfd_secret's hibernation inhibit | IMPL | records/author-calls.md:769's program grain under :776: E336 keeps a secret word out of the program's pages and zeroes what it leaves in registers, and the process image still reached any same-uid observer through a core, a tracer, the proc files, a sampler and a hibernation image. The profile names the requirement, the image's composed facts are checked against it, and the entry seals the process before any program code runs. Holds at rung 1 against observers short of the OS; the kernel's copy is O14's, the full observer KC95's. Designed by lowering-and-emit/LE58 | SH |`
- **Ledger row:**
  `| E<NN> | lower-level | design | Program placement: the (placement …) clause in parse.chiral with four refusals; Profile's placement field in kernel.chiral and its five match sites; placement-manifest in compile-front.chiral; at emit the census join over E336's sec-census, pg-mem, the seal-entry wrapper, pg-unsealed and pg-relax in compile-emit.chiral; nb-seal, nb-sys-prctl and nb-sys-memfd-secret in sys.chiral; rows 157 and 447 and the relaxing set in target-linux.manifest; the program grain's paragraph in lower.md | SH |`
- **The gate**, a new phase numbered at SPEC:
  - **Parse rows P1 to P5**, in `tools/test/profile-target.sh`'s pattern, each
    with a run mutant: the clause accepted with both axes, with one, in either
    order; each of the four refusals.
  - **Compile rows C1 to C4**, each with a mutant that removes its check and
    reddens it: a hand-set `rung-mem` label refused under a default
    requirement and under `(secrets registers)` (`pg-mem`), and admitted
    under `(secrets memory)`; an image under `(observer sealed)` whose
    emitter is mutated to skip the wrapper (`pg-unsealed`); a fixture
    registry carrying a `setuid` row, and a hand function other than
    `nb-seal` calling `nb-sys-prctl` (`pg-relax`); a source with no profile
    and no label, its image byte-identical to the build without this
    element.
  - **Executed rows X1 to X7** on a program compiled under
    `(observer sealed)`, the observer dropped to an unprivileged uid with
    `setpriv` since the suite runs as root and root passes the access check:
    X1, attach refused; X2, `/proc/<pid>/mem` and `/proc/<pid>/syscall`
    refused; X3, `kill -QUIT` leaves no core where the same program under
    `open` leaves one; X4, the program started under `step-count.py`'s
    tracer exits `seal-traced` and prints its line; X5, `/proc/<pid>/maps`
    holds the `secretmem` mapping, in a forked child too; X6,
    `perf_event_paranoid` read as 0 through a bind mount in a private mount
    namespace exits `seal-perf`; X7, `/proc` hidden the same way exits
    `seal-proc`. Each seal step has a mutant that drops it and reddens its
    row.
  - **A1:** the compiler rebuilt converges `C1 == C2`, equal to the
    committed binary, since no compiler source declares a placement clause.
- **Size:** about 470 lines of compiler and library code: the clause 60,
  `Profile` and its match sites 10, the projection 30, the census join and
  the three judges 90, the wrapper 30, `nb-seal` 200 (four steps, the
  `TracerPid` and integer parses, five failure lines), the two crossings 30,
  the registry rows and relaxing set 20. The gate about 380: script 220,
  fixtures 160. Basis: `mf-memory-of` (`parse.chiral:1043-1059`) and
  `port-gate` for the front half, the hand functions of `sys.chiral` for the
  seal.
- **Order:** after `E330`, `E301`, `E334` and `E336`, whose census this reads;
  `nb-seal` moves to a block when `LE56` builds. PG4 and the secret default
  reach a compiled program after `crypto-primitives/K68`; until then C1 runs
  over hand-set labels in `E336`'s K19 pattern, and the seal engages by an
  explicit `(observer sealed)`.
- **Owed rows**, for the session to open, since this run writes one file:
  **(1)** in [[arcs/unknown-program-arc]], a battery gate that runs a
  program's sealed build and asserts rows X1 to X5 hold (§5e row 13).
  **(2)** in [[bug-classes]], the three classes of §5f.
- **Related:** [[arcs/lowering-and-emit-arc]] `LE51` (`E330`), `LE54`
  (`E334`), `LE55` (`E336`), `LE56`; [[arcs/emitted-speed-arc]] `X19`
  (`E301`); [[arcs/crypto-primitives-arc]] `K68`;
  [[arcs/key-custody-arc]] `KC62`, `KC89`, `KC95`;
  [[arcs/ownership-and-trust-arc]] `O14`; [[arcs/enforcement-arc]] `N75`;
  [[arcs/unknown-program-arc]]; [[banks/profile]],
  [[banks/attack-position]]; [[decisions/decision-profiles]],
  [[decisions/decision-ceremony]]; `records/author-calls.md:758`, `:769`,
  `:776`, `:782`; FD-131, FD-169, FD-175, FD-190, FD-191, FD-202.

Every `E#` named here is minted. `LE56`, `K68`, `KC62`, `KC89`, `KC95`,
`O14` and `N75` are roster rows.

## 7. Residue for the session

- **The roster state.** The row reads `designed`
  (`docs/arcs/lowering-and-emit-arc.md:699`); the audit's `--mint` moves it.
  The row's title still names only dumps and attach among the paths; this
  design disposes all of §5c.
- **Owed research, one `FD` row**, pinning what §2 and §5 read from fetched,
  unpinned sources: `PR_SET_DUMPABLE.2const`, `core.5`, `proc_sys_fs.5`,
  `proc_pid_mem.5`, `proc_pid_syscall.5`, `process_vm_readv.2`,
  `perf_event_open.2`, `mlock.2`, `memfd_secret.2`, `proc_pid_status.5`, and
  OpenSSH's `platform-tracing.c` and `ssh-agent.c` and GnuPG's
  `common/sysutils.c`. Unread and owed with it: which notes a Linux core dump
  writes (the general registers and the vector state), whether a frozen
  task's user registers reach the hibernation image as §5c infers, and
  whether `secretmem`'s user count follows the file description as PG6 step
  4 assumes.
- **A bank shard is owed** for the position "the process image read from
  outside" in [[banks/attack-position]]; §5f is its draft.
- **[[banks/profile]] is stale** on Shard B's use-site half (`:112`), built
  by `E261`; a `doc-audit` brings it current and adds the placement clause
  as a shard once this element builds.
- **[[bug-classes]]** lacks the three classes §5f names.
- **The probes** p1 to p7 sit in the session scratchpad under `le58/`; the
  session archives them under `records/probes/`.
