---
row: syscall-custody/SC6
arc: syscall-custody
title: the port set refused at check over the crossing names the composite's defs name, with H8 re-keyed onto the same names as the emit floor (folds in SC7)
kind: law
origin: connect
req: 3
status: draft
updated: 2026-11-07
---

# syscall-custody/SC6: the port-check at check time, and H8 keyed on the crossing

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

The row is `docs/arcs/syscall-custody-arc.md:181`. `syscall-custody/SC7`
(`:182`) folds into this design: both rows choose the key a port set is compared
on, and the gate for one cannot run without the other (§6). Moving `SC7`'s
roster cell is the orchestrator's; this artifact does not touch it.

Measured 2026-11-07 against the working tree at `416850ec`, with `lib/` carrying
another session's uncommitted edits, and `bin/chirality-bin` as built at 00:06
that day. Line numbers are the working tree's.

The design audit re-read every cited line on 2026-11-07 at `HEAD` `f91daa76`,
the working tree again carrying another session's `lib/` edits, and ran one
probe (D, below). It corrected the census of crossings with no row (52 and
13, not 35 and 12), the reading of the `Sheet` fold, which is empty for every
program the gates compile, the cost of Shape A's entry and the basis of
A2's rejection, and it re-pinned §6's gate against the phase 5 rows the
check-time judgment moves.

## 1. The obligation

- **The row:** a program whose composite names a crossing outside its profile's
  port set is refused by a judgment that runs between the load and the peel,
  its reason a `Reason` value. H8 at emit compares the same key, the crossing
  name, so a grant of `sock-close` admits `sock-close` alone and a refusal names
  the crossing the program called.
- **Serves:** requirement 3 of [[arcs/syscall-custody-arc]], "A profile
  attenuates which crossings one component reaches", the cell the roster row
  gives. The program is the grain both halves keep. The finer grain is
  `syscall-custody/SC2`'s.
- **Goal:** [[goals/enforcement]], condition 1 through [[bug-classes]]
  `docs/definitions/bug-classes.md:404` ("a crossing outside the port set
  passes the check", P3.a at `:309`, cell R at check time) and `:63` (H8's
  aliasing hole), and condition 2 through cell J: the check-time refusal is a
  `Reason` constructor. H8's own text stays `errors-as-values/EV17`'s.

## 2. What the tree holds

- **Banks:** [[banks/port]] Shard 2 places a crossing behind an extern whose
  contract is chirality's (`docs/banks/port.md:116-120`). [[banks/profile]]
  holds a profile as a named module set over a frozen port set, and
  `docs/decisions/decision-profiles.md:26-28` states the port set as invariant
  across profiles. [[banks/capability]] Shard C files attenuation as
  present-but-unapplied (`docs/banks/capability.md:181-201`). None of them
  holds a check-time port judgment. The arc's own census
  (`docs/arcs/syscall-custody-arc.md:86-87`) files H8 as built and falsified for
  aliased wrappers.

### The shards

| what exists | where | rung | reached by |
|---|---|---|---|
| H6: a profile's port list is checked at its form. Each port must be a declared extern (`mf-port-unknown`) whose stored type crosses (`mf-port-pure`, `ty-crosses`) | `lib/surface/parse.chiral:993-1008`, sums at `:828-829` | ENFORCED | every load, phase 4 |
| the profile's stated meaning: "the imports above it are the manifest, the port list freezes which crossings the composite may use" | `lib/surface/parse.chiral:806-807` | DESIGNED | read by nothing |
| several profiles intersect into one manifest | `lib/lowering/compile-front.chiral:426-438` (`pm-isect`, `ports-manifest`) | ENFORCED | `bridge-sig`, `:490` |
| the crossing predicate on an extern: `sig-prim-crosses`, `ty-crosses` over the stored type | `lib/typing/kernel.chiral:405-406`, `ty-crosses` at `:323-328` | ENFORCED | H6, `crossings-of`, E204 |
| `Sheet.crossings`, sense (a) BINDS, the module's own effectful externs | `lib/module/loader.chiral:222-235`, schema at `lib/typing/kernel.chiral:167-174`, `:179-185` | ENFORCED | `cat-fenced`, `:299` |
| the senses stated: (b) REACHES "is a FOLD over (a) across imports", (c) OBJECT stays in H8 | `lib/typing/kernel.chiral:171-174` | DESIGNED | nothing computes (b) |
| a `Sheet` exists only for a declared `(module ...)` coordinate: "Nothing is charged when none is open" (`kinds-charge`). Of the ports floor only the façade declares one (`lib/ports/ports.chiral:55`), and it binds nothing of its own; no `lib/ports/*.port` registry declares a coordinate, so no `Sheet` holds `print`, `put` or any other registry crossing. The kernel's "real one import down, on those modules' own sheets" (`kernel.chiral:157-159`) does not hold of the registries | `lib/module/loader.chiral:364-376`; `grep -rn '^(module ' lib/ports` returns `ports.chiral:55` alone | ENFORCED | every load |
| the composite-time gate site and its precedent: `tot-gate` runs between `load-source-batched` and the peel, over every global the loader stored | `lib/lowering/compile-front.chiral:511-518`; `docs/definitions/totality.md:163-166`; scan at `lib/typing/totality-check.chiral:143-157` | ENFORCED | every compile |
| the settled scope of a profile gate: "Scope is the whole composite, as it is for the port set" | `docs/definitions/totality.md:178-179` | DESIGNED | `tot-scan` |
| the Reason sum, "one constructor per EVIDENCE SHAPE", eight tables listing each arm | `lib/typing/diag.chiral:125-146`, tables at `:163`, `:212`, `:229`, `:244`, `:281`, `:296`, `:343`, `:715` | ENFORCED | `dg-msg` at `compile-front.chiral:514` |
| `SheetErr`, the closed-sum precedent, and its note that a sense (c) reading would bring the def back into the reason; a sense (b) judgment at def grain has a def to blame on the same ground | `lib/module/loader.chiral:263-292`, note at `:280-282` | ENFORCED | `close-sheet` |
| the routing table, crossing name to wrapper label, 44 rows | `lib/lowering/tal/crossing-wraps.chiral:13-58` | ENFORCED | erase, loader, sys-linkage, H8 |
| four crossings share `nb-sys-close` (`close` `:21`, `sock-close`, `lsock-close`, `fd-close` `:42-44`); two share `nb-sys-poll` (`:23-24`). No other wrapper repeats (`uniq -c` over the value column) | `lib/lowering/tal/crossing-wraps.chiral` | ENFORCED as data | erase |
| erase turns `i-prim <crossing>` into `n-call dst <wrapper>`, dropping the crossing name at this line | `lib/lowering/tal/erase.chiral:235-240` | ENFORCED | every compile |
| the derivation precedent: `sys-bindings` is computed from `crossing-wraps` "so the erase-side routing and the linkage-side binding table cannot drift" | `lib/lowering/tal/sys-linkage.chiral:87-93` | ENFORCED | linkage |
| H8: `ports->wrappers` maps each port to its wrapper, `xw-instr` compares each `ti-call`'s label against that set, `cw-extern-of` names the first row carrying the wrapper | `lib/lowering/compile-emit.chiral:211-238`, offender `:260-264`, message `:386-389` | ENFORCED, falsified for aliases | `emit-elf-m`, `:376` |
| H8's scope: every reified object fn, the lifted closures included, the linked runtime excluded | `lib/lowering/compile-emit.chiral:198-210`, `:279-292` | ENFORCED | `emit-elf-m` |
| link-on-use precedent: `with-buf-lib` appends `buf-lib` only to an image that calls one of its routines | `lib/lowering/compile-emit.chiral:369-373`, stated at `lib/lowering/tal/erase.chiral:143-144` | ENFORCED | `emit-elf-m` |
| a name with a space is out of the surface's reach | `lib/lowering/tal/erase.chiral:146-147` | ENFORCED | `prim2lib-table` |
| collision of an object def with a linked label is refused | `lib/lowering/compile-emit.chiral:177-185`, refusal at `:392-393` | ENFORCED | `emit-elf-m` |
| phase 5's H8 rows: print and put only, no mutant reaches `manifest-offender` | `tools/test/syscall-manifest.sh:126-167`; [[bug-classes]] `:63` cell M | GATED, UNPROVEN | `run-tests.sh` phase 5 |
| phase 4: H6's parse and refusal rows, its mutant block | `tools/test/profile-target.sh:73-157`, `:178-299` | ENFORCED | phase 4 |

### Measured today

| probe | result | reading |
|---|---|---|
| `runs_profile_wrapper_alias_close.prog`, `(ports sock-close put)`, calls `fd-close` | compiles exit 0, runs to 16, prints nothing after the close | PRB-135 holds |
| `runs_profile_wrapper_alias_intersect.prog`, profiles meeting at `{sock-close}`, calls `fd-close` | compiles exit 0, runs to 19 | PRB-135 holds |
| `runs_profile_wrapper_alias_poll.prog`, `(ports nb-poll)`, calls its own `poll` | compiles exit 0, runs to 0 | PRB-135 holds |
| `(ports put adopt-fd)` over `ports/fd` and `ports/stdio`, calls `(fd-close (adopt-fd 9))` | check exit 1, "crossing close (nb-sys-close) is outside the declared profile port set" | the refusal names `close`, which the program never called |
| A. `(ports fd-close)`, calls `(fd-close (adopt-fd 9))` | check exit 0 | H8 cannot see `adopt-fd`: it lowers to `nb-id` (`erase.chiral:120`) and has no wrapper |
| B. `(ports put)` over `ports/stdio`, an unreached `(def shout (=> Str Unit) (lam (s) (print s)))`, `compile-main` calls `put` | check exit 1, refused naming `print` | H8 charges every object def, reached or not |
| C. `(ports put)` over `ports/stdio` and `protocol/inet`, `compile-main` calls `put` | check exit 1, refused naming `nb-sock-connect-in` | H8 charges imported library defs the program never calls |
| D (audit). `(import "prelude/prelude")`, a root `(module svc (cat C) (alt upper))` declaring `(extern print (=> Str Unit))` and `(extern put (=> Str Unit))` itself, `(ports put)`, `compile-main` calls `put` | check exit 0 | admitted today. `svc`'s `Sheet` binds both, so a judgment over the `Sheet` fold refuses it and one over def bodies admits it: the one program today that tells the two sets apart |

Probe A's source, the one the design leans on:

```
(import "ports/fd")
(target Svc (require run (-> I64 I64)))
(profile P (ports fd-close) (target Svc))
(def compile-main (=> I64 I64) (lam (n) (case (fd-close (adopt-fd 9)) (unit 7))))
```

### Censuses

- **Crossings with no `crossing-wraps` row.** `lib/ports/*.port` declares 52
  externs, and every one crosses: 47 spell `=>` outermost, and `pool-write`,
  `pool-read`, `pool-close`, `exit` and `halt` cross under a q0 binder. 44
  names key the table (`crossing-wraps.chiral:14-57`), five of them (`close`,
  `poll`, `raw-proc-spawn`, `run-elf`, `wait`) declared outside `lib/ports/`.
  Thirteen port crossings have no row: `adopt-fd`, `adopt-pty`, `env-close`,
  `env-open`, `env-view`, `poll2`, `pty-close`, `pty-read`, `sleep-ms`,
  `sock-accept`, `sock-listen`, `sock-send-fd`, `time-mono`. That is PRB-136's
  count (`records/lenses/problems.md:1904`) and `enforcement/N71`'s. The first
  draft of this census read 35 and 12 off `grep '^(extern [^ ]* (=>'`, which
  misses the five q0-bound crossings and every column-aligned declaration;
  `pty-read` (`lib/ports/pty.port:37`, two spaces before `(=>`) is the one of
  the thirteen it dropped. PRB-136's own "twelve" is a different set, the
  thirteen less `adopt-fd`, the one a `prim2lib` row lowers. Outside the ports
  floor, externs under `lib/` and `prog/` with `=>` on their line and no row
  number thirty, from `backend-open` and `be-peek` (`prog/prapanca/backend.chiral`)
  and `port`, `port-close` (`prog/scriba/puffer.chiral`) to the region-buffer
  and seal externs; how many of those `ty-crosses` reads as crossings turns on
  `row-crosses` over rows such as `(row (st s))`, which this census did not
  run. H6 accepts every crossing as a port. H8 governs none of them.
- **Profiles that already list unwrapped crossings.** Five of the six demo
  profiles: `prog/demo/profile-duo.chiral:14-15` (`env-open`, `env-view`,
  `env-close`), `profile-headless.chiral:13`, `profile-node-render.chiral:14-16`
  (`sock-send-fd`, `poll2` besides), `profile-node-sensor.chiral:13-15`
  (`sock-listen`, `sock-accept`), `profile-tomodachi.chiral:31-33`. Their
  authors wrote port sets in source crossing names, H8's blind spot included.
- **The prelude.** `lib/prelude/prelude.chiral` declares 35 externs, every one a
  pure `->` arrow (`grep -c '(extern'`, and `grep '(extern [^ ]* (=>'` returns
  nothing). `sig-prim-crosses` reads all 35 as non-crossings today.
- **Gate rows a check-time rule would move.** Phase 4's positive profile rows
  carry no def that names a crossing (`profile-target.sh:62-121`). Phase 5's
  `"the port set is per-CROSSING, not per-module"` (`syscall-manifest.sh:151`)
  imports `ports/stdio`, which declares `print`, `put` and `trace`
  (`lib/ports/stdio.port:10-12`) and binds none of them in sense (a), grants
  `(ports put)`, and must emit. Phase 5's three H8 refusals, `:138`, `:142`
  and `:161`, compile a program calling `print` under a set without it and pin
  `E76 profile REFUSED emit: crossing print`. Under the check-time judgment
  `front-load` refuses each first, so the pinned text never prints: the three
  rows move with the alias fixtures (§6).

### Prior art

[[records/findings]] FD-154 (`records/findings.md:5142-5165`) is the survey this
design rests on. Pony's tokens, Austral, Wyvern, Koka and Effekt refuse at type
check keyed on the authority's own type or label. E withholds at load by
reference. WebAssembly refuses at instantiation by `(module, item)` name and
keeps one index per import even when names repeat (WASMSYNMOD:334). The two
label-keyed cases, Pony's `--safe` package allowlist and seccomp's `(arch, nr)`,
grant per label and both have measured bypasses. FD-154's open item (i), no
system refusing at emit as its only judgment, supports the order here: check
first, floor beneath. Its item (ii), no source measuring a check-time key and a
lower floor disagreeing on one program, is answered on this tree's side by
probes A to C above. No research is owed.

## 3. The delta

1. **No check-time judgment exists.** The kernel admits probe A and the three
   alias fixtures. The only port refusal is H8's, after lowering.
2. **The row's stated fold is the wrong set.** The fold of each `Sheet`'s
   `crossings` across imports (`kernel.chiral:171-172`) is the set of crossings
   the composite's modules *bind*, and in today's tree it is empty for every
   program the gates compile: no `lib/ports/*.port` registry declares a
   coordinate, and nothing is charged outside one (§2). A judgment over that
   fold admits probe A, the three alias fixtures and every phase 5 refusal.
   Where a module does bind what it serves, the fold holds every crossing it
   binds, not the ones its defs call: probe D grants `(ports put)` over a module
   binding `print` and `put`, and that fold refuses it, while
   `parse.chiral:806-807` makes the port list a narrowing *below* the imports.
   It is the wrong set either way: empty where the crossings come from the
   registries, and too wide where a module binds them. The set the judgment needs
   is the crossings the composite's defs *name*: every `t-prim n` in a body the
   loader stored, with `sig-prim-crosses n`. At composite scope
   (`totality.md:178`) every def is scanned, so the transitive closure through
   calls is the union over defs and needs no call graph. That is sense (b) at
   the grain the tree settled, and the kernel comment's "a FOLD over (a)"
   misstates it.
3. **H8's key loses the crossing at erase.** `erase.chiral:235-240` writes the
   wrapper label into the call, so from that point four crossings are one label
   and H8 cannot separate them, however it compares. Re-keying H8 needs one call
   target per crossing in the object code.
4. **The refusal names the wrong crossing.** `cw-extern-of` is a many-to-one
   inverse, first row wins.
5. **H8 has no run mutant** ([[bug-classes]] `:63`, cell M `part`), and no
   fixture exercises aliasing.

**Verdict:** a real delta.

## 4. The shapes

The check-time half has one shape the tree forces: the judgment sits where
`tot-gate` sits (`compile-front.chiral:516`), for the reasons
`totality.md:163-166` gives (the last point with a whole checked `Sig`, before
`specialize-singletons` and `closconv-sig` rewrite bodies), at the scope
`totality.md:178` settles, over the predicate H6 already uses
(`parse.chiral:1004`). Its reason takes a `Reason` arm because its evidence is a
def, a crossing and a profile, which no existing arm carries
(`diag.chiral:125`), and cell J counts `Reason` and `Judg` constructors. The
shapes below differ on the open question: how the object code keeps one target
per crossing when four crossings share one wrapper body.

### Shape A: a per-crossing entry, derived from the table

- **Form:** a label per crossing, computed from the crossing name alone under a
  spelling the surface cannot reach (the space-in-name precedent,
  `erase.chiral:146-147`). The function lives in `crossing-wraps.chiral`, the
  leaf erase can import (`crossing-wraps.chiral:4-6`). Erase writes the entry
  label into the call at `:235-240`. Each entry is a TIFn whose body calls its
  wrapper with its own parameters and returns, built from the table and the
  wrapper's arity in `link-lib`, the way `sys-bindings` is built
  (`sys-linkage.chiral:87-93`). One wrapper has no arity there:
  `nb-heap-allocated` is a label in the x64 trailing block, not a `TIFn`
  (`lib/lowering/x64/mach.chiral:565-573`), so its entry takes its arity from
  its extern's spine, `(=> Unit I64)` (`lib/ports/process.port:36`), and the
  SPEC picks which of the two sources every entry reads. An entry is appended
  only when the object program calls it (`with-buf-lib`'s rule, `compile-emit.chiral:369-373`). H8's
  vocabulary becomes the entry labels: the allow set is the entries of the
  ports, and the label inverts to its crossing by construction, so
  `cw-extern-of` retires. A `ti-call` from object code straight to a wrapper
  label is refused as a crossing reached around its entry.
  - *Variant A2:* the entry as a second label at the wrapper's offset, with
    no body. It saves the entry's frame and jump. The change is one more
    `a-label` per row where `emit-fn` places a function's own
    (`lib/lowering/mach/emit-core.chiral:538`), which every target shares, and
    the assembler resolves it unchanged (`lib/lowering/mach/asm-reloc.chiral:49-59`,
    `:77-81`). A callable label with no `TIFn` already exists:
    `nb-heap-allocated`, placed in the x64 trailing block
    (`lib/lowering/x64/mach.chiral:565-573`). The first draft rejected A2 on
    "label resolution that `ck-tiprog`, `first-dup-go` and the tal reference
    interpreter have never seen", and the audit could not measure that:
    `ck-tiprog` resolves no call target (`lib/lowering/tal/sys-check.chiral:71-77`);
    the tal checker and interpreter resolve `i-call` over the typed IR before
    erase (`lib/lowering/tal/check.chiral:245-248`, `lib/lowering/tal/eval.chiral:167-170`),
    where a crossing is still an `i-prim` and no wrapper label exists; and
    `first-dup-go` (`lib/lowering/compile-emit.chiral:177-184`) walks `TIFn`
    names, so it would not see an alias, which the space-in-name spelling keeps
    out of the surface's reach as it keeps A's entry.
- **Costs:** per crossing invocation, one extra `call` into the entry's own
  frame: the prologue (`push rbp`, `mov rbp,rsp`, `sub rsp`), one store per
  parameter (`store-params`, `lib/lowering/mach/emit-core.chiral:524-540`), the
  teardown (`mov rsp,rbp`, `pop rbp`) and a `jmp` to the wrapper, since a
  `ti-call` whose result the next `ti-ret` returns, with at most six
  arguments, is emitted as a tail call (`tail-call-of`, `emit-core.chiral:425-445`;
  `x-tca`, `lib/lowering/x64/mach.chiral:1065-1080`). The wrapper's own `ret`
  returns to the caller. About 7 + k instructions for a crossing of k
  arguments, k at most 6 in today's table (`nb-sys-mmap`), beside a syscall; one entry per
  distinct crossing a program calls. Emitted bytes move,
  so the BUILD RULE runs (`C1 == C2`). No registry row is added; `ck-tiprog` is
  untouched, since an entry holds no `ti-sys`.
- **Forbids:** two crossings sharing one call target in object code. Injectivity
  follows from the spelling, so no later table edit can reopen the alias.

### Shape B: a wrapper body per crossing

- **Form:** `crossing-wraps` made injective by hand. `nb-sys-close` gains three
  copies (`nb-sys-close-fd` and so on, `sys.chiral:207-210` each), `nb-sys-poll`
  one (`:309-313`), each with its own `sys-row` in
  `lib/lowering/tal/target-linux.manifest`. H8's existing comparison then
  separates them, and `cw-extern-of` becomes exact.
- **Costs:** four duplicated bodies; four new `sys-row` entries at numbers 3 and
  7, widening the permitted set `syscall-custody/SC4` must custody and adding
  rows `syscall-custody/SC1` must keep distinguishable; a new check that the
  table's value column stays injective, since the hand-kept property is the
  only thing standing between the next crossing over `close(2)` and PRB-135
  again. That check is a second statement of a fact the table could carry by
  construction, the disease `kernel.chiral:161-165` names.
- **Forbids:** body sharing at the syscall layer. It does give `ck-tiprog` a
  per-crossing key, which no row asks for.

### Shape C: the crossing name carried as data to the chokepoint

- **Form:** the call keeps the crossing beside the wrapper: a field on
  `ti-call`, or a `ti-cross` arm on `TInstr` (`lib/lowering/tal/ir.chiral:20-37`),
  written at erase and read by H8. The emitted machine code stays as today.
  - *Variant C2:* the crossing's index passed at run time as an argument to the
    wrapper, which checks it against a permitted set. That moves the refusal to
    run time and changes every wrapper's arity, the opposite of P3.a.
- **Costs:** 404 `ti-call` sites over 8 files for a field, or a new arm in every
  total case over `TInstr` (ssa, optimize, check, reify, eval, emit, two mach
  files). The identity lives only in the IR: the binary keeps one target per
  wrapper, so the object-code reading Wasm gives (one index per import) does not
  hold below emit, and an optimizer rewrite that rebuilds a call has to carry
  the field with nothing checking that it did.
- **Forbids:** nothing at run time.

## 5. The call

- **Chosen:** Shape A, the derived per-crossing entry, with the check-time
  judgment beside `tot-gate`. A puts the crossing identity into the object code
  as a call target, which is the object-level form of Wasm's one index per
  import, and derives it from the single table the tree already treats as the
  one representation (`crossing-wraps.chiral:4-6`, `sys-linkage.chiral:87-93`).
  B reaches the same comparison through a hand-kept invariant and a wider
  registry. C keeps the identity only as an IR annotation over a surface ten
  times A's. Against A2 the ground is narrower than the first draft stated
  (Shape A2, above). A2 saves about 7 + k instructions per crossing call,
  beside a syscall, and adds the image's second call target that no `TIFn`
  defines. A keeps every target object code calls a `TIFn`, so the walks over
  the image's function list see each entry: `ck-tiprog` over the whole image
  (`compile-emit.chiral:383`) checks that an entry holds no `ti-sys`, and
  `first-dup-go` checks its label, at the cost of the instructions and of
  link-on-use for the entries. The design keeps A on that uniformity.

### Which crossings the port set names

The port set names crossings in sense (b) at composite grain: the extern names
the composite's defs name, as the program declares them. H6 already makes the
port vocabulary extern names that cross (`parse.chiral:1001-1005`), the
check-time systems in FD-154 key on the authority's own name, and five of the
six demo profiles list crossings H8 cannot see. H8 is the floor beneath it on
the same key. A program ships when both admit. Where they disagree on one
program:

| case | example | verdict | reading |
|---|---|---|---|
| (b) refuses, (c) admits | probe A: `adopt-fd` lowers to `nb-id` and leaves no call; a crossing named only in a branch `fold` removes; a crossing named in an erased position; a def the prune skips | refused, at check | H8's admission is its stated bound: it sees only crossings that leave a call to an entry. The port set governs the crossing the program named |
| (c) refuses, (b) admits | lowering writes an entry no source def named, or a call reaches a wrapper around its entry | refused, at emit | a lowering defect. E204's honesty rule (`loader.chiral:466-474`) keeps every table key a crossing, so after A every entry in object code comes from a `t-prim` the check saw, and no pass under `lib/lowering/` writes a crossing's name (audit grep, 2026-11-07). The diagnostic does not name the lowering step, and at emit it cannot: H8 sees the object program, not the pass that wrote the call. It names the crossing and the object fn carrying the call, which `xw-fns` already walks, and since the check passed on the same port set, such a refusal reads as a lowering defect by construction. The text's form stays `errors-as-values/EV17`'s |
| both admit, sets differ | (b) holds `adopt-fd`, (c) does not | admitted | (c) is a subset of (b) on the wrapped crossings by construction |

Probes B and C stay as they are: H8 and the check both charge the whole
composite, reached or not, as `totality.md:178-179` settles. Narrowing either to
entry reachability is the refinement that note names, and no row asks for it.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Which sense does a port set name? | RESOLVED | sense (b), the crossing names the composite's defs name: H6's port vocabulary (`parse.chiral:1001-1005`), FD-154's check-time precedents, the demo profiles (§2) |
| 2 | Fold of `Sheet.crossings` or fold over def bodies? | RESOLVED | def bodies: the Sheet fold is empty for every registry-imported program today and too wide over a module that binds what it serves (probe D), and `parse.chiral:806-807` places the port list below the imports. The kernel comment at `kernel.chiral:171-172` is amended at build to say so, with `:157-159`, whose registries carry no sheet |
| 3 | Scope: whole composite or reachable from the entry? | RESOLVED | whole composite, `docs/definitions/totality.md:178-179` |
| 4 | Where the judgment runs | RESOLVED | `front-load`, after `tot-gate`, `compile-front.chiral:516-518` and `totality.md:163-166`. A load-time check beside `cat-fenced` would run per module extent, before later defs exist, and that site stays free for `tool-authority/TA12` |
| 5 | The reason's form | RESOLVED | a new `Reason` arm carrying the subject `subj-def`, the crossing and the profile whose port set lacks it, per `diag.chiral:125`. With several profiles the first one lacking the crossing is the evidence |
| 6 | How object code keeps one target per crossing | RESOLVED | Shape A, above |
| 7 | Crossings with no wrapper (`adopt-fd`, `env-open`, ...) must now be listed | RESOLVED | they are crossings by their own declaration (`lib/ports/fd.port:24-32`) and H6 accepts them as ports. No profiled program a dispatched phase compiles calls one: phases 4 and 5 call `cap-use`, `print` and `put`. The `runs_profile_wrapper_alias_*` fixtures call `adopt-fd` unlisted, and no phase reaches them (phase 12 lists `punch/reject_*.prog` only, `tools/test/test-floor.sh:44`) |
| 8 | Whether the prelude's externs are crossings | DEFERRED(`tool-authority/TA15`) | the judgment reads `sig-prim-crosses`, so it counts what that ruling makes cross. All 35 are `->` today |
| 9 | A declaration check at load beside `cat-fenced` | DEFERRED(`tool-authority/TA12`) | this design does not use that site |
| 10 | J for H8's text | DEFERRED(`errors-as-values/EV17`) | this design changes which name the text carries. The form stays EV17's |
| 11 | M for `ck-tiprog` | DEFERRED(`enforcement/N11`) | the run mutant below reaches H8 only |
| 12 | `SC7`'s roster cell | DEFERRED(`syscall-custody/SC7`) | the orchestrator moves it; the element below covers it |

No NEEDS-AUTHOR.

## 6. The mint packet

- **Elements:** one, covering `SC6` and `SC7`. The key choice is shared, and
  the gates interlock: once the check refuses the alias fixtures, phase 5 can
  only reach H8 through a compiler built with the check poisoned off, so neither
  half's gate stands without the other's build.
- **Band:** `UNASSIGNED`. The arc reserves no block
  (`docs/arcs/syscall-custody-arc.md` header), so the mint takes the next free
  number tree-wide (`docs/decisions/decision-lane-split.md:51-60`).
- **Catalog row:**
  `| E<NN> | **The port-check is the type-check, and H8 is keyed on the crossing**: a program whose composite names a crossing outside its profiles' intersected port set is refused between the load and the peel, beside `tot-gate`, over every `t-prim` in every stored body whose extern crosses (sense (b) at composite grain); the reason is a `Reason` arm carrying the def, the crossing and the profile. Erase calls a per-crossing entry derived from `crossing-wraps`, linked on use, so the object code keeps one call target per crossing; H8 compares entries, names the crossing called, and refuses a call that reaches a wrapper around its entry. Closes PRB-135; refuses `adopt-fd` outside the port set, which H8 cannot see | design; `lib/typing/port-gate.chiral` (new), `lib/typing/diag.chiral`, `lib/lowering/compile-front.chiral`, `lib/lowering/tal/crossing-wraps.chiral`, `lib/lowering/tal/erase.chiral`, `lib/lowering/tal/sys-linkage.chiral`, `lib/lowering/compile-emit.chiral` | Wasm one index per import (WASMSYNMOD:334), Pony/Austral/Wyvern/Koka/Effekt check-time authority keys (FD-154) (law) | SH |`
- **Ledger row:**
  `| E<NN> | profile | design | The port-check at check time and H8 keyed on the crossing. Check: phase 4 gains a check-time refusal of `(ports fd-close)` over `(fd-close (adopt-fd 9))` naming `adopt-fd` and `compile-main`, the three alias fixtures refused at check, each naming a crossing outside its set (the walk takes a head before its arguments, so `fd-close` precedes `adopt-fd`), every refusal pinned on the Reason's text, which names the def and H8's does not, and two admissions: `(ports put)` over `ports/stdio`, and probe D's root module binding `print` and `put` under `(ports put)`; phase 5 builds one compiler from its base blob with the check-time gate switched off by a `sed` over that blob, the way its `poison` rows build theirs (`syscall-manifest.sh:71-102`), runs it through `CHIRALITY_COMPILE` (`bin/chirality:56`), and moves to it the three H8 refusals `:138`, `:142`, `:161`, beside the three alias fixtures, each pinned on `crossing <the crossing called>` and `is outside the declared profile port set`; every phase 5 mutant is one more `sed` expression over that same blob, so it reaches both compilers; mutants, each with its pinned red set: the check-time gate returning ok (phase 4's four refusals), the gate folding `Sheet.crossings` (phase 4's four refusals and probe D's admission), H8 re-keyed on the wrapper label (phase 5's three alias rows), erase calling the wrapper directly (phase 5's profiled positive rows `:135`, `:151`, `:157` and its six gate-off rows, the around-the-entry text carrying no "outside the declared profile port set"); BUILD RULE `C1 == C2` | `syscall-custody/SC6`, `syscall-custody/SC7` | SH |`
- **Size:** about 11 files and 280 lines. The basis, per file:
  - `lib/typing/port-gate.chiral`, new, about 70: a walk over the 17 `Term`
    arms (`lib/surface/syntax.chiral:22-39`) with the `KArm` list and the
    default, about 35; the fold over globals against the intersected set with
    the first lacking profile, about 25; the header.
  - `lib/typing/diag.chiral`, about 16: the arm and one line in each of the
    eight tables (§2), and its message.
  - `lib/lowering/compile-front.chiral`, about 6: the import and one case in
    `front-load`.
  - `lib/lowering/tal/crossing-wraps.chiral`, about 4: the entry-label function.
  - `lib/lowering/tal/erase.chiral`, about 3: `:235-240` calls the entry.
  - `lib/lowering/tal/sys-linkage.chiral`, about 20: the entries built from the
    table and `link-lib`'s arities.
  - `lib/lowering/compile-emit.chiral`, about 30 changed: H8 over entries, the
    around-the-entry arm under a declared profile, the message with the object
    fn carrying the call, link-on-use of the entries in
    `emit-elf-m`, `cw-extern-of` retired, the scope comment at `:198-210`.
  - `lib/typing/kernel.chiral`, about 6: the sense (b) comment at `:171-172`
    and the re-export claim at `:157-159`.
  - `tools/test/profile-target.sh`, about 50: six rows and two mutants.
  - `tools/test/syscall-manifest.sh`, about 65: the gate-off compiler, three
    alias rows, three moved rows re-pinned, and two mutants.
  - The ledger and [[bug-classes]] rows `:63` and `:404` at landing.
  The line counts are estimates from the sites' sizes; nothing was built.
- **Related:** [[arcs/syscall-custody-arc]], `syscall-custody/SC7`,
  `syscall-custody/SC2`, `syscall-custody/SC5`, `tool-authority/TA12`,
  `tool-authority/TA15`, `errors-as-values/EV17`, `enforcement/N11`,
  `lowering-and-emit/LE33`, [[records/findings]] FD-154,
  `records/lenses/problems.md` PRB-135, [[definitions/totality]].

Every `E#` named here is already minted. Where one is owed, this names a roster
row instead.
