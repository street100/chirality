---
row: lowering-and-emit/LE66
arc: lowering-and-emit
title: the sealed image's provenance. What makes an image's bytes trustworthy at entry is its install by root into a directory chain only root writes, checked outside the image before entry where `:790`'s (g) launcher exists, and witnessed by the seal against an honest misinstall under either answer; a staged certificate and a measured hash add nothing at rung 1 that root's install lacks. The classes go to `LE58` §5f. **Blocking condition**: `LE58` designed
kind: law
origin: new
req: 4
status: blocked
updated: 2026-11-18
---

# lowering-and-emit/LE66: the sealed image's provenance

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

Measured 2026-11-18 at `HEAD` `adc66c10`. The roster row reads `designed`
(`docs/arcs/lowering-and-emit-arc.md:707`). `LE58` is designed and blocked on
`records/author-calls.md:789` and `:790`; `:789` is settled
(`docs/decisions/decision-seal-user-namespace.md`), `:792` is settled bound to
`:790` (`docs/decisions/decision-seal-pid-namespace.md`), and `:790` is
`NARROWED`, awaiting the author between (f) alone and (f) with (g)
(`docs/decisions/decision-seal-entry-window.md` §7). This design works under
either answer and §5 names what changes. Probes R1 to R7 ran on this sandbox's
kernel, Linux 6.12.109, `suid_dumpable` 0, as root under
`tools/contain/contain.sh -m 1024 -t 900` in a private mount namespace on a
tmpfs, each actor at uid 65534 through `setpriv` with its groups cleared;
sources (`img.c`, `wr.c`, `rn.c`, `lnch.c`, `run.sh`, `run2.sh`) sit in the
session scratchpad under `le66/src/`, unarchived.

## 1. The obligation

- **The row:** the canonical seal states what makes the bytes it runs the
  bytes the profile meant, and holds it. Today `LE58`'s step 0 (`:790`)
  witnesses that the kernel entered the image non-dumpable, which an image
  owned by its own executor at mode 0111 also earns (FD-208 P3), and that
  owner can rewrite the file between runs: R1c below rewrote such an image,
  and the next run entered at dumpable 0 and printed the rewritten bytes. A
  seal routine is code inside the image, so a party that rewrites the image
  removes the seal with it. The row chooses among the install owner, a staged
  and certified image (`docs/decisions/decision-reflective-floor.md:52`,
  `docs/decisions/decision-deployment-custody.md:30`) and a measured hash,
  says where the check sits so that a rewriter cannot remove it, and gives
  `LE58` §5f the classes it lacks
  (`docs/decisions/decision-seal-entry-window.md` §6, "Provenance").
- **Serves:** requirement 4 of [[arcs/lowering-and-emit-arc]], "Every state
  claim over one of this arc's elements names code that says what the claim
  says" (`docs/arcs/lowering-and-emit-arc.md:204`): `LE58`'s claim is that a
  sealed program's image reaches no observer short of the OS, and the claim
  rests on the image being the one the compile judged.
- **Goal:** [[goals/self-hosting]] condition 5 through the arc; the guarantee
  serves [[goals/key-custody]] through `LE58`.

## 2. What the tree holds

- **Bank:** no bank names an image's install or provenance. The nearest shard
  is [[banks/attack-position]] Shard 10, "the process image read from
  outside" (`docs/banks/attack-position.md:286-304`), swept by `LE58`'s
  design. Its every seal-held row assumes the image that runs is the image the
  compile emitted; this row's classes are the same position read the other
  way, the image written from outside before or between entries. The sweep
  after §5 copies Shard 10 and extends it; a new bank is not warranted, and
  the extension is owed to Shard 10 (§7).

| what exists | where | rung | reached by |
|---|---|---|---|
| the compile writes every image owned by the user who compiles it, at the umask's mode plus execute | `bin/chirality:130`, `:137` (`chmod +x "$out"`) | IMPLEMENTED | every `chirality compile` |
| no install step: the tree's one install line is a symlink into the user's own `~/.local/bin` | `bin/chirality:5` | absent | nothing |
| the seal and its step 0, designed and blocked | `docs/arcs/parts/lowering-and-emit-LE58.md` §5b PG6 (`:412-444`); step 0 by `decision-seal-entry-window.md` §5 | DESIGNED | nothing |
| (g)'s launcher and its three conditions, the first that it runs only images fixed at install | `decision-seal-pid-namespace.md` §7, conditions (i) to (iii) | DESIGNED, bound to `:790` | nothing |
| a fixed-argument `execveat` crossing, registered | `lib/lowering/tal/sys.chiral:259-262`; `lib/lowering/tal/target-linux.manifest:45` (322) | IMPLEMENTED | `nb-sys-exec-elf` (`sys.chiral:264-277`) |
| `openat2` and a check held on the descriptor it returns, so "no path is re-resolved between the check and the removal" | `sys.chiral:649-670`, `:673-676`; manifest `:70` (437) | IMPLEMENTED (`E257`) | the bounded run's cgroup walk |
| `fstat`, returning `st_ino` alone | `sys.chiral:693-707`; manifest `:73` (5) | IMPLEMENTED (`E257`) | the same |
| `fstatfs`, returning `f_type` alone | `sys.chiral:709-721`; manifest `:74` (138) | IMPLEMENTED (`E257`) | the same |
| the reflective floor, a judgment staged in and frozen at install | `lib/typing/reflect-floor.chiral`, zero importers; `ownership-and-trust/O5` (`E45`) | SEEDED | nothing |
| the bootstrap's independent reconstruction | `lib/evidence/ddc.chiral`; `ownership-and-trust/O1` (`E53`), contested | SEEDED | `lib/evidence/test-floor.chiral` |
| the trusted path, a prompt that another process poses as | `docs/definitions/bug-classes.md:497`, owner `key-custody/KC75` | absent | nothing |
| a measured or signed boot stage, the crypto sites a class names as "signature, code, owed (B1, B2)" | `docs/definitions/bug-classes.md:400`, `:405`, `:421` | absent, no row | nothing |

**Ledger rung:** the seal is `LE58`'s and unbuilt (`lowering-and-emit-LE58.md:213`);
nothing in [[status-ledger]] names an install or an image's owner.

### The measurement, R1 to R7

| probe | what ran | result |
|---|---|---|
| R1 | the image `65534:65534` at 0111 in a directory uid 65534 owns, running; the same uid `chmod 0700` and `open(O_RDWR)` | `chmod` succeeds; the open fails `ETXTBSY`; the running image prints its original marker 15 of 15 times |
| R1c | the same image, not running; the owner `chmod 0700`, writes 16 bytes over the marker, `chmod 0111` | every step succeeds; the next run enters at dumpable 0 and prints `MARKER-REWRITTEN` 15 times |
| R2 | the image `root:root` at 0711 in a root-owned 0755 directory; the same party | `chmod` fails `EPERM`, the open `EACCES`, a create beside it `EACCES`; the image runs unchanged at dumpable 0 |
| R3 | the image `root:root` at 0711 in a directory uid 65534 owns; the party renames its own 0111 file over it | the rename succeeds; the path now names `nobody:nogroup 111`, which by P3 enters at dumpable 0 |
| R4 | R3 in a sticky 1777 directory | the rename fails `EPERM`; the root-owned image stays |
| R5 | (g): `/mnt/seal` root-owned 0755, the image `root:4242` at 0710, a launcher `root:4242` at 2755 that opens the fixed path `O_PATH|O_NOFOLLOW`, `fstat`s the descriptor, refuses unless uid 0, gid 4242, mode 0710 and a regular file, then `execveat`s that descriptor with `AT_EMPTY_PATH` | the image enters at dumpable 0 and runs |
| R6 | R5 with the image misinstalled at 0770 | the launcher reads `uid=0 gid=4242 mode=770` and exits `refused: provenance`, code 8 |
| R7 | R5 with `/mnt/seal` misinstalled to uid 65534; the party renames its own 0111 file over the fixed path | the rename succeeds; the launcher, at egid 4242, reads `uid=65534 gid=65534 mode=111` and refuses; without the check it would confer group 4242 on the party's code, `:792`'s K1 class |

R1's `ETXTBSY` is not in the pinned `v6.12` source: `do_open_execat` holds no write denial (LXEXECC:884-917) and neither does the fork path's executable reference (LXFORKC:619-624), so 6.12.109's refusal comes from a later stable change, unpinned. IMA's own comment over `ima_bprm_check` assumes the denial and rests its certainty on it (`IMAMAIN:593-597`, a comment that recurs in the pin). A design that leaned on it would hold on some 6.x kernels and not others; the root install of R2 holds on every one, since the party cannot open the file for write at all.

### Prior art

Pinned 2026-11-19 UTC (session date 2026-11-18) by `tools/xlat/xlat.sh`, each fetched by `curl` at HTTP 200: `FSVERITYRST`, `IPERST`, `IMAPOLABI`, `LXFUSERST` (kernel `v6.12`, raw), `SSHMISCC` (OpenSSH `V_10_6_P2`, raw), `APPLEHR`, `APPLETN3127`, `APPLELC` (Apple developer documentation JSON, transcribed by a script in the session scratchpad, so their quotes resolve against the transcription). Reused: `IMAMAIN`, `IMAPOLICY`, `DMVERITY` (FD-111, FD-116), `SDEXEC`, `SDSERVICE`, `APPLEPSG` (FD-208, FD-212), and FD-207, FD-208, FD-211. No `FD` row holds the new pins; it is owed (§7).

- **IMA appraisal.** The kernel's default appraisal policy appraises the files root owns: an `APPRAISE` rule selecting `.fowner = GLOBAL_ROOT_UID` (`IMAPOLICY:224`, recurring at `:228` with a signature required) and the documented policy IMAPOLABI:119 "appraise fowner=0". On failure under enforcement the `execve` is refused, IMAMAIN:482 "if (rc && (ima_appraise & IMA_APPRAISE_ENFORCE))" and then `-EACCES`. The kernel selects what it appraises by the install owner, and the reference value comes from an extended attribute verified against a kernel keyring.
- **fs-verity.** It binds an inode's bytes: FSVERITYRST:25 "After this, the file is made readonly, and all reads from the file are" verified, and FSVERITYRST:347 "- Verity files are readonly.  They cannot be opened for writing or". It binds no path, FSVERITYRST:352 "can also still be renamed, deleted, and linked to.", and alone it is FSVERITYRST:41 "By itself, fs-verity only provides integrity protection, i.e.". Authentication is someone's check of the digest: first among its options, FSVERITYRST:71 "- Trusted userspace code.  Often, the userspace code that accesses", an application loader FSVERITYRST:79 "retrieving its fs-verity digest using `FS_IOC_MEASURE_VERITY`_, then" verifying it; its built-in signatures FSVERITYRST:496 "- Builtin signature verification does *not* make the kernel enforce" that a file has verity at all.
- **dm-verity and IPE.** DMVERITY:64 "and the salt.  This hash should be trusted as there is no other authenticity", so the root hash is trusted from a verified boot. IPE, merged in 6.12, refuses execution of code without an authorized reference: IPERST:103 "IPE specifically targets the risk of tampering with user-space executable", IPERST:114 "check to ensure that the code's integrity is intact and that they match an" IPERST:115 "authorized reference value (digest, signature, etc) as per the defined", naming IPERST:129 "-  Malicious end users of the system" among the tamperers. Both are host policy loaded by root after a measured boot.
- **Apple.** Code signing is enforced by the kernel at mapping, APPLEPSG:2682 "contrast, code signing provides protection when Mach objects are memory mapped as"; the trust cache binds a release, APPLEPSG:3594 "The static trust cache completely locks a set of binaries to a given version of macOS.". The hardened runtime refuses "process memory space tampering" (APPLEHR:7) and debugger attach unless the target opts in, APPLEHR:23 "Debugging tool entitlement: A Boolean value that indicates whether the app is a debugger and may attach to other processes or get task ports." The resource that holds the secret checks the code asking: APPLETN3127:57 "It’s the code’s way of saying “If you see me again, here’s how you tell it’s really me.”" and APPLETN3127:60 "macOS solves this problem by recording your app’s DR in its database of apps authorized to access the microphone.". Launch constraints put the check on the parent: APPLELC:16 "The constraint applies to the executable file for the process that launches the constrained executable", and APPLELC:19 "The kernel doesn’t launch a process if its executable file contains any embedded launch environment constraints that aren’t satisfied.". Every Apple check sits outside the code it checks, in the kernel, the trust cache or the resource's daemon, under a signing root anchored in the boot.
- **systemd.** `ExecStart=` carries no integrity option. It resolves a bare name over SDSERVICE:1603 "full path using a fixed search path determined at compilation time.", never the caller's `PATH`; integrity comes from the image the unit runs in, SDEXEC:261 "if the used image contains the appropriate integrity data" under `RootHash=` (dm-verity), with `RootHashSignature=` (SDEXEC:284-292) and `RootImagePolicy=`'s default `root=verity+signed+...` (SDEXEC:338), and from `ProtectSystem=` (SDEXEC:1452-1466), which mounts the vendor tree read-only. The manager, root, is the checker.
- **OpenSSH.** `safe_path` holds a file to its install chain, SSHMISCC:2319 "* Check a given path for security. This is defined as all components" and SSHMISCC:2321 "* of the file or root and no directories must be group or world writable.", refusing SSHMISCC:2376 "\"bad ownership or modes for directory %s\", buf);". The owner and directory chain rule, with root as the admitted owner, is R2 and R3 stated as a check.
- **FUSE.** An unprivileged mount ignores set-id: LXFUSERST:233 "setuid and setgid bits when executing programs.  To ensure this" LXFUSERST:234 "fusermount always adds \"nosuid\" and \"nodev\" to the mount options". The owner a `stat` reports on such a mount is the daemon's answer, and a page it serves later is the daemon's too (read, unmeasured: the sandbox's `/dev/fuse` is root-only and no daemon was run).

Across IMA, fs-verity, IPE, Apple, systemd and OpenSSH: the check of a
program's bytes sits outside the program, under a root that root or the boot
installed. None checks from inside the
image it protects.

## 3. The delta

Subtracting §2:

- **No rule names the image's owner.** Step 0 reads the kernel's entry state,
  which an executor-owned 0111 image earns (P3), and R1c rewrote one between
  runs with step 0 passing. Root ownership closes the rewrite (R2), and a
  directory the executor can write reopens it by rename (R3).
- **No check sits where a rewriter cannot remove it.** The seal is inside the
  image. Under (g) the launcher is outside it and runs before the image is
  entered, and its design carries no provenance check: R7 shows a misinstalled
  directory turning the launcher into K1.
- **The compile hands the user a file the user owns** (`bin/chirality:137`),
  and no install step exists that writes a sealed image root-owned into a
  root-only chain.
- **§5f lacks the classes**: an image rewritten or replaced between entries,
  a launcher's check raced against its exec, a filesystem its observer serves,
  a self-check voided by the rewriter, and the trusted path.

**Verdict:** a real delta.

## 4. The shapes

Two questions: what root of trust names the bytes, and where the check of it
runs. The tree does not settle either.

### Shape A: a measured hash checked by the seal

- **Form:** the compile or the install records a digest; a step in `nb-seal`
  hashes the image and refuses a mismatch.
- **Costs:** a hash primitive in the seal (`E206`'s SHAKE256,
  unbuilt) and a read of its own file, which the image cannot do: it is
  unreadable to its executor by step 0's own condition, so the step needs
  `/proc/self/exe` opened for read, which the file's mode refuses to the
  executing uid as it refused the party's open in R2 (read from the mode,
  unmeasured for the image's own open).
- **Forbids:** nothing a rewriter needs. The rewritten image carries the
  rewriter's seal or none: R1c's next run is the rewriter's code from its
  first instruction. This is the reason `:790` removed its (d), "a check of
  its own code is code a tracer that wrote the image can write too"
  (`decision-seal-entry-window.md` §2, P1). No published system in §2 checks
  from inside.

### Shape B: the install owner, witnessed by the seal (step 0b)

- **Form:** after step 0, `nb-seal` opens `/proc/self/exe` with `O_PATH`,
  `fstat`s it, and refuses unless it is a regular file owned by uid 0 with no
  group or other write bit, every directory from `/` to it is owned by uid 0
  with no group or other write bit (SSHMISCC:2319-2321 with root alone
  admitted), and its mount honours set-id (`statfs` `ST_NOSUID` clear). Exit
  `seal-provenance`.
- **Costs:** four fixed-argument crossings beside `E257`'s, a `/proc` read
  that step 2 already makes and fails closed on (`LE58` §5e row 7), and a host
  cost: a sealed image cannot sit on a mount a host made `nosuid`.
- **Forbids:** an honest misinstall from running sealed: P3's executor-owned
  image, R3's replaceable directory, a `nosuid` mount, and every FUSE mount an
  unprivileged party makes (LXFUSERST:233-235). It also refuses an honest
  image a FUSE daemon serves before the daemon can swap a page under it. It
  does not forbid a rewrite: a party that writes the image writes step 0b out
  of it. Step 0b has step 0's standing exactly, a witness to an honest install
  (`decision-seal-entry-window.md` §7, corrections: step 0 "witnesses an
  honest install and is answerable by a hostile starting party").

### Shape C: the install owner, checked by (g)'s launcher on the descriptor it executes

- **Form:** the launcher walks its fixed path from `/` with one `openat2` per
  component, `O_PATH|O_NOFOLLOW` and `RESOLVE_NO_SYMLINKS|RESOLVE_NO_MAGICLINKS`,
  `fstat`ing each held directory (uid 0, no group or other write), opens the
  image the same way and refuses unless uid 0, gid the launcher's own group,
  mode 0710, regular, on a mount that honours set-id; then `execveat`s that
  descriptor with `AT_EMPTY_PATH`, so the inode checked is the inode entered.
  Exit `launch-provenance`. R5 to R7 measured a single-component form.
- **Costs:** about 100 lines in the launcher, which `LE58` builds under (g);
  no crossing beyond `E257`'s `openat2` sibling, `fstat` widened, and the
  registered `execveat`. Nothing in the image.
- **Forbids:** a launcher that confers its group on bytes root did not
  install (R7, K1), and a check of one inode followed by an `execve` of a path
  that may name another (CWE-367). A rewrite of the image needs root, and the
  kernel refuses the image's `execve` to anything that lacks the group
  (`decision-seal-pid-namespace.md` §1, G2; `decision-seal-entry-window.md`
  §7, C2 to C4). It exists only under (g).

### Shape D: a measured digest checked by the kernel, as host policy

- **Form:** a deployment loads an IMA appraisal policy over `BPRM_CHECK`
  (IMAPOLABI:114-119) or an IPE policy allowing `op=EXECUTE` only for
  dm-verity or signed fs-verity files (IPERST:166, FSVERITYRST:83-96), with
  keys in a kernel keyring after a measured boot.
- **Costs:** root's configuration of the host, a filesystem that supports
  verity (ext4, f2fs or btrfs; this sandbox's tmpfs and virtiofs do not), a
  signing key and its custody. Chirality writes none of it at rung 1.
- **Forbids:** an executed image whose digest has no authorized reference,
  against every party the boot chain does not trust, root after boot included
  where the policy is locked. The seal cannot confirm it holds: reading the
  policy is a self-check (Shape A's flaw), and `/sys/kernel/security` is
  root's.

### Shape E: a staged and certified image, its certificate checked at entry

- **Form:** a stager compiles the source, runs the compile's judges, and
  writes the image into the install with a certificate naming its digest
  (`decision-deployment-custody.md:30`, `:42`); the launcher or the seal
  compares the image against the certificate at entry.
- **Costs:** the stager, which no row builds (`O5`'s freeze is "reached from
  the install path", `docs/arcs/ownership-and-trust-arc.md:58`, and no install
  path exists, `bin/chirality:5`); the hash primitive; and under (g) a read of
  the image the launcher's group lacks at mode 0710.
- **Forbids:** at entry, nothing Shape C lacks at rung 1. The certificate is
  stored on the disk the image is on and written by the party that installs
  it; a party that can rewrite the image at rest rewrites the certificate or
  the launcher beside it, and a party that cannot is held by C already. What
  the stager adds is upstream of entry: that the bytes root installs are the
  compile's output for the profile's source, the class
  `docs/definitions/bug-classes.md:421` names "a backdoor survives the
  fixpoint" and hands to `O1`. The digest earns its place only where the
  checker is itself measured from the boot, which is rung 2 and the B1 and B2
  sites (`docs/definitions/bug-classes.md:400`, `:421`).

## 5. The call

- **Chosen: the install owner is the root of trust, checked outside the image
  where something outside exists, and witnessed inside it under either
  answer.** Shape C where `:790` takes (g); Shape B under both answers, its
  predicate tightened under (g); Shape D admitted as host hardening that
  composes, required by nothing; Shape E's stager homed upstream; Shape A
  removed.
- **Why the install owner.** Rung 1 trusts the kernel and root
  (`docs/definitions/trust-boundary.md:123-129`), and R2 measured that a root
  install in a root-only chain refuses every write, replace and `chmod` a
  same-uid party tries, on every 6.x kernel whatever its `ETXTBSY` rule. IMA's
  default policy selects the same set by owner (`IMAPOLICY:224`, `IMAPOLABI:119`),
  and OpenSSH's `safe_path` states the same chain rule (SSHMISCC:2319-2321).
  A digest or a certificate defends at entry only against a party rung 1
  already trusts or against one that rewrites them too (Shape E), so P6
  (`PRINCIPLES.md:222-224`) cuts them at rung 1, and P5 (`:192-198`) seats
  the digest at rung 2, where a measured boot makes its checker
  trustworthy.
- **Why outside.** P1 (`PRINCIPLES.md:26-29`) and `:790`'s removal of its (d):
  the rewriter writes any check the image holds. Every system in §2's prior
  art checks from outside.
- **Why the witness too.** P4 (`PRINCIPLES.md:126-129`) and `:612`, the
  canonical carries the most hardened handling: the honest misinstall the row
  was opened for (P3) passes step 0 silently, and step 0b refuses it at the
  first run, before a hostile party uses the opening. Under (g), step 0b also
  refuses an image entered by any path but the launcher's group, so (g) cannot
  silently degrade to (f).

### 5a. What each answer to `:790` gets

| part | (f) with (g) | (f) alone |
|---|---|---|
| the check outside the image | Shape C in the launcher, `launch-provenance` | none exists; the kernel's `execve` rule alone sits between the human and the image |
| step 0b's predicate | the image is uid 0, mode exactly 0710, its gid equal to the process's effective gid and different from its real gid (entered through a set-group-id transition, the launcher's); the launcher already walked the chain | the image is uid 0 with no group or other write bit, every directory to it is uid 0 with no group or other write bit, and its mount honours set-id |
| against a hostile same-uid party who would rewrite or replace the image | refused: the party cannot write a root-only chain (R2), the launcher refuses bytes root did not install (R7), and the image's mode, 0710, refuses its `execve` to anything without the group, a launcher started under a tracer, `no_new_privs` or a notifier included (G2, C2 to C4) | refused only where the human installed correctly: a root install resists the rewrite (R2); where it does not, the rewriter removes step 0b with the rest of the seal, a named limit |
| a page served later by a filesystem the party controls | closed by the kernel: a launcher on a `nosuid` mount confers no group (LXFUSERST:233-235), and the fixed path lies in root's tree | refused at entry by step 0b's set-id test while the honest image runs |
| a secret released by group (a key file `root:G` at 0640) | reachable by the launcher's fixed image alone | no such release exists: the image runs at its user's ids, and anything it can read, its user reads directly |
| a secret the human types | the trusted path, a limit: a same-uid party writes the human's `PATH`, aliases and shell files and starts a look-alike of the launcher, which holds no group and can still ask for the passphrase (CWE-426) | the same limit |
| gate rows | V1 to V7 | V1 to V3 |

The one difference that matters: under (g) a sealed image's provenance holds
against the canonical adversary; under (f) alone it holds against an honest
mistake, as step 0 does.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | The root of trust for an image's bytes at entry | RESOLVED: root's install, the file and every directory to it owned by uid 0 with no group or other write bit | rung 1 trusts root (`trust-boundary.md:123-129`); R2, R3; P6 against the digest at rung 1 (Shape E) |
| 2 | Where the check runs | RESOLVED: outside the image where `:790` admits a launcher (Shape C); a witness inside it under both answers (Shape B) | P1 and `:790`'s (d) (`decision-seal-entry-window.md` §2); P4 and `:612` for the witness |
| 3 | A measured hash checked by the seal, the row's third option | RESOLVED: removed | Shape A: the image cannot read itself under step 0's condition, and a rewriter writes the check; P1 |
| 4 | A staged and certified image | DEFERRED(`ownership-and-trust/O5`, `ownership-and-trust/O1`): the stager that writes the install and the reconstruction that certifies it | `docs/arcs/ownership-and-trust-arc.md:54`, `:58`; at entry it adds nothing at rung 1 over question 1 (Shape E). The install step itself is owed a row (§6) |
| 5 | A digest checked by the kernel (IMA, IPE, fs-verity, dm-verity) | RESOLVED: admitted as host hardening that composes with the seal; the canonical does not require it | P5: its root is a measured boot, rung 2; the seal cannot confirm it (Shape D) |
| 6 | Step 0b under `:790`'s admission for a readable install | RESOLVED: admitted with step 0 | the admitted party already holds code write in the window, a `/proc/<pid>/mem` descriptor (p10) or a tracer's register write (A2), so admitting its rewrite of the file admits nothing more; the admission's scope is unchanged |
| 7 | The `ETXTBSY` refusal R1 measured | RESOLVED: not relied on | absent from the pinned `v6.12` source (LXEXECC:884-917), present on 6.12.109; root's install refuses the write on either (R2) |
| 8 | A host that mounts its install trees `nosuid` | RESOLVED: under (f) alone, step 0b refuses an image there | `:612`; FUSE and every unprivileged mount are `nosuid` (LXFUSERST:233-235), so the test admits only a mount root made. Under (g) the kernel already refuses: the launcher's group is not conferred on a `nosuid` mount |
| 9 | Which answer to `:790` | RESOLVED: (f) with (g), ruled by the author 2026-11-19 (`records/author-calls.md:790`) | §5a's left column applies: Shape C in the launcher, step 0b's (g) predicate, gate rows V1 to V7. The (f)-alone column stays as the record of what the other answer got |
| 10 | The trusted path | DEFERRED(`key-custody/KC75`) | `docs/definitions/bug-classes.md:497`; no check at the image reaches a program the human never started |
| 11 | An image changed at rest while the host is down, or by root | RESOLVED: a named limit at rung 1; its rung-2 hold is owed a roster row (§6, owed row 2) | `trust-boundary.md:123-135`; the B1 and B2 sites no row holds (`bug-classes.md:400`, `:421`) |

Question 9 resolved 2026-11-19: the author ruled `:790` (f) with (g), which
selects §5a's left column. `LE58` takes it when it returns to its audit.

## 5f. Position sweep: the image written from outside, and Shard 10

Shard 10 of [[banks/attack-position]] (`:279-297`), copied with one column
added: whether the row's hold rests on the image being the one the compile
emitted. Every seal-held row does, so this row is beneath all of them.

| class | CWE (`CVCWECSV`) | held by (`LE58`) | rests on provenance |
|---|---|---|---|
| a core dump exposes registers and pages | 528 (`:450`) | PG6 step 1 | yes |
| a debugger reads a running process | 200 (`:174`), 668 (`:569`) | PG6 step 1 | yes |
| a tracer attached before the process protects itself | 668 (`:569`) | step 2, step 0, and (g)'s kernel refusal (`:790`, `:792`) | yes |
| a proc file or `process_vm_readv` reads another process | 200 (`:174`), 497 (`:427`) | PG6 step 1 | yes |
| a performance sampler reads user registers | 200 (`:174`) | PG6 steps 1 and 3 | yes |
| a secret in unlocked memory paged to swap | 591 (`:506`) | type (`E336`), PG4 | yes |
| a power-state transition writes RAM to disk | 1272 (`:860`) | PG6 step 4 | yes |
| a process undoes its own protection | 270 (`:232`) | PG5 (c), at compile | yes: the judge judged the compiled image, and a rewritten one holds what its writer put there |
| a process hands its own memory out by a descriptor | 669 (`:570`) | type, PG4, a limit | yes |
| a privileged observer, firmware, the die | 1300 (`:888`), 1191 (`:809`), 1239 (`:827`) | limit, `key-custody/KC95` | no |
| the protection skipped on a host it cannot inspect | 276 (`:237`) | PG6 fails closed | yes |

The classes this row adds:

| class | CWE (`CVCWECSV`) | today | held by |
|---|---|---|---|
| the image's bytes rewritten by a party that owns or can write the file, between entries | 732 (`:604`), 276 (`:237`) | every image is its compiler's user's at 0755 (`bin/chirality:137`); R1c rewrote one and it passed step 0 | (g): construction, root's install (R2), with Shape C refusing anything else (R6, R7) and the kernel's group gate; (f) alone: step 0b refuses the honest misinstall, the hostile rewrite of one is a limit |
| the image replaced at its path by a party that can write its directory | 732 (`:604`) | open (R3); a sticky directory refuses it (R4) | the chain rule: Shape C under (g), step 0b under (f) alone |
| the image's file written while it runs | 732 (`:604`) | `ETXTBSY` on 6.12.109 (R1), absent from `v6.12` (LXEXECC:884-917) | construction: root's install refuses the open (R2) on any kernel |
| a check of one file followed by the entry of another, by path | 367 (`:322`) | no launcher exists | construction: Shape C enters the descriptor it checked (`execveat`, `AT_EMPTY_PATH`); a judge reads that the launcher's one exec crossing is that call |
| a launcher conferring its group on code its caller selects | 829 (`:665`) | `:792` condition (i), K1 | Shape C: a fixed path, root's install checked (R7) |
| the image's pages served by a filesystem its observer controls | 345 (`:303`) | open; an unprivileged mount reports any owner (read, unmeasured) | (g): the kernel ignores set-id there (LXFUSERST:233-235); (f) alone: step 0b's set-id test |
| an image's authenticity read from the image itself | 345 (`:303`), 693 (`:591`) | none built | removed by construction: Shape A is refused, and every holding check sits outside the image or witnesses honest error alone |
| the human starts a different program than the sealed one: `PATH`, an alias, a shell file the same uid writes | 426 (`:367`), 427 (`:368`) | open | limit, `key-custody/KC75`; under (g) a secret released by group stays out of the look-alike's reach |
| an image changed at rest while the host is down, or rolled back to an older install | 494 (`:424`), 353 (`:311`), 1329 (`:911`) | open | limit at rung 1, where root and the boot are trusted; a measured and signed stage at rung 2 (B1, B2), owed a row |

Absent from [[bug-classes]] by name, for the register: an image rewritten or
replaced between entries by a party that can write it or its directory; a
launcher's check raced against its exec; an image served by a filesystem its
observer controls; and an image's authenticity read from the image itself.
The trusted path is present (`bug-classes.md:497`).

## 6. The mint packet

- **Elements:** none of its own. The row folds into `LE58`'s element when
  `LE58` returns to its audit. Step 0b is a step of `nb-seal`, its refusal
  takes a code from PG6's unique-code census, and Shape C is a check inside
  (g)'s launcher, which `LE58` builds under (g)
  (`decision-seal-pid-namespace.md` §6, "LE58's text"). The two constrain each
  other: under (g) step 0b's predicate is the launcher's. A separate element
  would build steps inside another element's routines, the fold
  `lowering-and-emit/LE35` took into `LE60`
  (`docs/arcs/lowering-and-emit-arc.md:312`). The roster row's state
  moves to `closed` when `LE58`'s design carries the text below.
- **Band:** `UNASSIGNED`, as `LE58`'s.
- **What `LE58` takes:**
  - **PG6 step 0b**, after step 0: §5a's predicate for the answer `:790`
    gives, through four fixed-argument crossings: `nb-sys-open-self-exe`
    (`openat`, `AT_FDCWD`, `/proc/self/exe`, `O_PATH|O_CLOEXEC`, row 257),
    `nb-sys-fstat-own` (row 5, returning mode, uid and gid where
    `nb-sys-fstat-ino` returns `st_ino`), and under (f) alone
    `nb-sys-readlink-self-exe` (row 89) with an `openat2` sibling resolving
    one component under `RESOLVE_NO_SYMLINKS|RESOLVE_NO_MAGICLINKS`, and
    `nb-sys-fstatfs-flags` (row 138, `f_flags`). Each enters the
    seal-preserving set (PG5 (c)). Failure exits `seal-provenance`.
  - **Under (g), the launcher's check**: Shape C, exiting
    `launch-provenance`, and PG5 (c)'s judge applied to the launcher image:
    its one exec crossing is `nb-sys-execveat` on the checked descriptor.
  - **§5c**, one row: "the image's bytes rewritten or replaced by a party
    that can write the file or its directory", disposed as §5a's third row.
  - **§5d**, two refusals: `seal-provenance` (PG6, at run, before the
    program's first instruction) and, under (g), `launch-provenance` (the
    launcher, before the image's `execve`).
  - **§5f**, the nine rows above.
  - **Gate rows**, in `LE58`'s executed pattern, the program and its observer
    at one unprivileged uid through `setpriv`, each with a mutant that drops
    its check and reddens it:
    V1, an image owned by the running uid at 0111 exits `seal-provenance`
    where step 0 alone passes (R1c's precondition);
    V2, a root-owned 0711 image in a directory the running uid owns exits
    `seal-provenance` (R3's precondition);
    V3, a root-owned image in a root-only chain runs (R2), under (f) alone
    with the 0711 mode and under (g) through the launcher;
    under (g) also V4, the image at 0770 refused `launch-provenance` (R6);
    V5, the launcher's directory owned by the running uid, refused
    `launch-provenance` before any rename and, with the party's own file
    renamed over the path, refused again (R7);
    V6, a root-owned 0711 image with no group gate, entered directly, exits
    `seal-provenance` under (g)'s predicate;
    V7, the judge refuses a launcher image whose exec crossing is
    `nb-sys-execve` by path.
- **Size:** under (f) with (g), about 220 lines: step 0b 60 (the file
  predicate and the gid comparison), two crossings 30, the launcher's walk and
  check 100, the judge clause 30; gates about 180, script 100 and fixtures 80.
  Under (f) alone, about 230: step 0b 160 (the path's components walked from
  `/`, each opened and `fstat`ed), four crossings 70; gates about 110. Basis:
  `E257`'s `openat2` and `fstat` crossings at 15 lines each
  (`sys.chiral:649-721`) and R5's launcher, 30 lines of C for one component.
- **Owed rows**, for the session to open, since this run writes one file:
  **(1)** an install step that writes a sealed image root-owned into a
  root-only chain, and under (g) at `root:G` 0710 beside the launcher, where
  today the compile hands the user a file the user owns (`bin/chirality:137`);
  its home is `ownership-and-trust` beside `O5`, whose freeze is "reached from
  the install path". **(2)** a measured and signed stage at rung 2, the B1 and
  B2 sites the classes at `bug-classes.md:400`, `:405` and `:421` cite and no
  row holds, which seats question 11's limit.
- **Related:** [[arcs/lowering-and-emit-arc]] `LE58`, `LE35`;
  [[arcs/ownership-and-trust-arc]] `O1` (`E53`), `O5` (`E45`);
  [[arcs/key-custody-arc]] `KC75`, `KC95`; [[banks/attack-position]] Shard
  10; [[decisions/decision-seal-entry-window]],
  [[decisions/decision-seal-pid-namespace]],
  [[decisions/decision-seal-user-namespace]],
  [[decisions/decision-deployment-custody]],
  [[decisions/decision-reflective-floor]]; `records/author-calls.md:605`,
  `:612`, `:790`, `:792`; FD-111, FD-116, FD-207, FD-208, FD-211, FD-212.

Every `E#` named here is minted. `LE58`, `KC75`, `KC95` are roster rows.

## 7. Residue for the session

- **The fold.** The row reads `designed`. It mints nothing: once its audit
  passes, `LE58`'s design takes §6's text and this row closes.
- **Owed research, one `FD` row**, holding the pins this run added and
  quoted: `FSVERITYRST`, `IPERST`, `IMAPOLABI`, `LXFUSERST`, `SSHMISCC`,
  `APPLEHR`, `APPLETN3127`, `APPLELC`. Unread and owed with it: the stable
  change that put `ETXTBSY` back on 6.12.109 (R1); the `statfs` `ST_NOSUID`
  flag's page (`statfs.2`); how a POSIX ACL granting write shows in the group
  bits of `st_mode` (`acl.5`), which step 0b's test relies on; and a FUSE
  daemon reporting a root-owned 0711 file, measured where `/dev/fuse` admits
  it. Apple's `get-task-allow` page answered 404; `APPLEHR:23` stands for it.
- **Owed to Shard 10** of [[banks/attack-position]]: §5f's nine rows, and the
  column naming which holds rest on provenance.
- **Owed to [[bug-classes]]**: the four classes §5f names.
- **The probes.** R1 to R7 sit in the session scratchpad under `le66/src/`,
  for the session to archive beside `LE58`'s.
- **For `LE58`'s return, not decided here:** whether (g)'s image checks it was
  entered through the set-group-id transition before condition (ii) drops the
  group; §5a's step 0b under (g) does, by comparing the effective gid with
  the real one.

⚑ *2026-11-18, from FD-215 (`records/findings.md`):*
- *§5f row 8 and Shape B rest on "FUSE and every unprivileged mount are
  nosuid (LXFUSERST:233-235)". Only `fusermount` adds nosuid. FUSE mounts inside
  a user namespace (LXFUSEINODEC:1994), and the kernel withholds set-id
  through `mnt_may_suid`'s three tests: the flag, the caller's own mount
  namespace, and a superblock whose user namespace contains the caller
  (LXNAMESPACEC:5722-5723). Both ids must also map (LXEXECC:1648).
  `ST_NOSUID` reports only the first test.*
- *Under (g) the kernel's own test governs, so (g) holds, and the citation
  becomes LXNAMESPACEC.*
- *Under (f) alone, step 0b's `ST_NOSUID` reading may come back clear on a
  mount made inside a user namespace. That case is unmeasured.*
- *Gaps this design does not name: an overlay's lower layer can change under
  a running image with no ETXTBSY (LXOVLRST:570-571, :616-618), and `O15`'s
  install step must stage the file and rename it into place, since changing a
  live path's mode is the LXEXECTOCTOU race.*
- *R1's ETXTBSY is from a stable revert present in 6.12.109
  (LXEXEC612109:915) and absent at the v6.12 tag.*
