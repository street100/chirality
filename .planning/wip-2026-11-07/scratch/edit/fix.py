import sys
p = "/workspace/chirality/docs/arcs/parts/syscall-custody-SC6.md"
s = open(p).read()
def rep(old, new):
    global s
    n = s.count(old)
    if n != 1:
        sys.exit("anchor count %d: %r" % (n, old[:80]))
    s = s.replace(old, new)

# audit note
rep("""another session's uncommitted edits, and `bin/chirality-bin` as built at 00:06
that day. Line numbers are the working tree's.
""", """another session's uncommitted edits, and `bin/chirality-bin` as built at 00:06
that day. Line numbers are the working tree's.

The design audit re-read every cited line on 2026-11-07 at `HEAD` `f91daa76`,
the working tree again carrying another session's `lib/` edits, and ran one
probe (D, below). It corrected the census of crossings with no row (52 and
13, not 35 and 12), the reading of the `Sheet` fold, which is empty for every
program the gates compile, the cost of Shape A's entry and the basis of
A2's rejection, and it re-pinned §6's gate against the phase 5 rows the
check-time judgment moves.
""")

# shard rows
rep("| the crossing predicate on an extern: `sig-prim-crosses`, `ty-crosses` over the stored type | `lib/typing/kernel.chiral:405-406` |",
    "| the crossing predicate on an extern: `sig-prim-crosses`, `ty-crosses` over the stored type | `lib/typing/kernel.chiral:405-406`, `ty-crosses` at `:323-328` |")
rep("""| the senses stated: (b) REACHES "is a FOLD over (a) across imports", (c) OBJECT stays in H8 | `lib/typing/kernel.chiral:171-174` | DESIGNED | nothing computes (b) |
""", """| the senses stated: (b) REACHES "is a FOLD over (a) across imports", (c) OBJECT stays in H8 | `lib/typing/kernel.chiral:171-174` | DESIGNED | nothing computes (b) |
| a `Sheet` exists only for a declared `(module ...)` coordinate: "Nothing is charged when none is open" (`kinds-charge`). Of the ports floor only the façade declares one (`lib/ports/ports.chiral:55`), and it binds nothing of its own; no `lib/ports/*.port` registry declares a coordinate, so no `Sheet` holds `print`, `put` or any other registry crossing. The kernel's "real one import down, on those modules' own sheets" (`kernel.chiral:157-159`) does not hold of the registries | `lib/module/loader.chiral:364-376`; `grep -rn '^(module ' lib/ports` returns `ports.chiral:55` alone | ENFORCED | every load |
""")
rep("`SheetErr`, the closed-sum precedent, and its note that a sense other than (a) would bring the def back into the reason |",
    "`SheetErr`, the closed-sum precedent, and its note that a sense (c) reading would bring the def back into the reason; a sense (b) judgment at def grain has a def to blame on the same ground |")
rep("| `lib/lowering/compile-emit.chiral:216-237`, offender `:260-264`, message `:386-389` |",
    "| `lib/lowering/compile-emit.chiral:211-238`, offender `:260-264`, message `:386-389` |")

# measured today: probe D
rep("""| C. `(ports put)` over `ports/stdio` and `protocol/inet`, `compile-main` calls `put` | check exit 1, refused naming `nb-sock-connect-in` | H8 charges imported library defs the program never calls |
""", """| C. `(ports put)` over `ports/stdio` and `protocol/inet`, `compile-main` calls `put` | check exit 1, refused naming `nb-sock-connect-in` | H8 charges imported library defs the program never calls |
| D (audit). `(import "prelude/prelude")`, a root `(module svc (cat C) (alt upper))` declaring `(extern print (=> Str Unit))` and `(extern put (=> Str Unit))` itself, `(ports put)`, `compile-main` calls `put` | check exit 0 | admitted today. `svc`'s `Sheet` binds both, so a judgment over the `Sheet` fold refuses it and one over def bodies admits it: the one program today that tells the two sets apart |
""")

# censuses
rep("""- **Crossings with no `crossing-wraps` row.** 35 crossings (`=>` externs) are
  declared across `lib/ports/*.port`. Twelve have no row: `adopt-fd`,
  `adopt-pty`, `env-close`, `env-open`, `env-view`, `poll2`, `pty-close`,
  `sleep-ms`, `sock-accept`, `sock-listen`, `sock-send-fd`, `time-mono`.
  Outside the ports floor, thirteen more: `backend-open`, `bbuf-snapshot`,
  `be-peek`, `buf-from-arr`, `buf-snapshot`, `hbuf-from-arr`, `hbuf-snapshot`,
  `notify`, `port`, `port-close`, `seal`, `seal-bytes`, `secret-reveal`
  (`grep '^(extern [^ ]* (=>'` against the table's keys). H6 accepts every one
  as a port. H8 governs none of them.""",
"""- **Crossings with no `crossing-wraps` row.** `lib/ports/*.port` declares 52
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
  run. H6 accepts every crossing as a port. H8 governs none of them.""")
rep("""- **Gate rows a check-time rule would move.** Phase 4's positive profile rows
  carry no def that names a crossing (`profile-target.sh:62-121`). Phase 5's
  `"the port set is per-CROSSING, not per-module"` (`syscall-manifest.sh:151`)
  imports `ports/stdio`, which binds both `print` and `put`, grants `(ports
  put)`, and must emit.""",
"""- **Gate rows a check-time rule would move.** Phase 4's positive profile rows
  carry no def that names a crossing (`profile-target.sh:62-121`). Phase 5's
  `"the port set is per-CROSSING, not per-module"` (`syscall-manifest.sh:151`)
  imports `ports/stdio`, which declares `print`, `put` and `trace`
  (`lib/ports/stdio.port:10-12`) and binds none of them in sense (a), grants
  `(ports put)`, and must emit. Phase 5's three H8 refusals, `:138`, `:142`
  and `:161`, compile a program calling `print` under a set without it and pin
  `E76 profile REFUSED emit: crossing print`. Under the check-time judgment
  `front-load` refuses each first, so the pinned text never prints: the three
  rows move with the alias fixtures (§6).""")

# delta 2
rep("""2. **The row's stated fold is the wrong set.** The fold of each `Sheet`'s
   `crossings` across imports (`kernel.chiral:171-172`) is the set of crossings
   the composite's modules *bind*. Phase 5's row at `syscall-manifest.sh:151`
   grants `(ports put)` over `ports/stdio`, which binds `print` too, and must
   emit; `parse.chiral:806-807` makes the port list a narrowing *below* the
   imports. A judgment over that fold refuses both. The set the judgment needs""",
"""2. **The row's stated fold is the wrong set.** The fold of each `Sheet`'s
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
   registries, and too wide where a module binds them. The set the judgment needs""")

# shape A costs
rep("""- **Costs:** one extra `call` and `ret` per crossing invocation, beside a
  syscall; one entry per distinct crossing a program calls.""",
"""- **Costs:** per crossing invocation, one extra `call` into the entry's own
  frame: the prologue (`push rbp`, `mov rbp,rsp`, `sub rsp`), one store per
  parameter (`store-params`, `lib/lowering/mach/emit-core.chiral:524-540`), the
  teardown (`mov rsp,rbp`, `pop rbp`) and a `jmp` to the wrapper, since a
  `ti-call` whose result the next `ti-ret` returns, with at most six
  arguments, is emitted as a tail call (`tail-call-of`, `emit-core.chiral:425-445`;
  `x-tca`, `lib/lowering/x64/mach.chiral:1065-1080`). The wrapper's own `ret`
  returns to the caller. About 7 + k instructions for a crossing of k
  arguments, k at most 4 in today's table, beside a syscall; one entry per
  distinct crossing a program calls.""")

# A2
rep("""  - *Variant A2:* the entry as a second label at the wrapper's offset in the
    emitter's offset table, with no body. It saves the call, and it needs an
    emitter change in `lib/lowering/x64/emit.chiral` plus label resolution that
    `ck-tiprog`, `first-dup-go` and the tal reference interpreter have never
    seen.""",
"""  - *Variant A2:* the entry as a second label at the wrapper's offset, with
    no body. It saves the entry's frame and jump. The assembler would place it
    unchanged, one more `a-label` in the stream (`lib/lowering/mach/asm-reloc.chiral:49-59`,
    resolved at `:77-81`). What has never met a call target with no `TIFn` is
    the tal floor: the tal checker refuses one, "call: unknown tal function"
    (`lib/lowering/tal/check.chiral:248`), the reference interpreter refuses
    one the same way (`lib/lowering/tal/eval.chiral:170`), and the collision
    refusal `first-dup-go` (`lib/lowering/compile-emit.chiral:177-184`) walks
    `TIFn` names, so an alias label would sit outside it. `ck-tiprog` resolves
    no call target and is not among them.""")

# call
rep("""A2's saved call does not pay for an emitter change and three
  checkers meeting a label kind they have never resolved.""",
"""A2 saves a few instructions beside a syscall and, for them, puts a call
  target with no `TIFn` in front of two resolvers that refuse one and outside
  the collision check (Shape A2, above).""")

# (b)/(c) table row
rep("""| (c) refuses, (b) admits | lowering writes an entry no source def named, or a call reaches a wrapper around its entry | refused, at emit | a lowering defect. E204's honesty rule (`loader.chiral:466-474`) keeps every table key a crossing, so after A every entry in object code comes from a `t-prim` the check saw |""",
"""| (c) refuses, (b) admits | lowering writes an entry no source def named, or a call reaches a wrapper around its entry | refused, at emit | a lowering defect. E204's honesty rule (`loader.chiral:466-474`) keeps every table key a crossing, so after A every entry in object code comes from a `t-prim` the check saw, and no pass under `lib/lowering/` writes a crossing's name (audit grep, 2026-11-07). The diagnostic does not name the lowering step, and at emit it cannot: H8 sees the object program, not the pass that wrote the call. It names the crossing and the object fn carrying the call, which `xw-fns` already walks, and since the check passed on the same port set, such a refusal reads as a lowering defect by construction. The text's form stays `errors-as-values/EV17`'s |""")

# Q2
rep("""| 2 | Fold of `Sheet.crossings` or fold over def bodies? | RESOLVED | def bodies: the Sheet fold refuses `syscall-manifest.sh:151`, and `parse.chiral:806-807` places the port list below the imports. The kernel comment at `kernel.chiral:171-172` is amended at build to say so |""",
"""| 2 | Fold of `Sheet.crossings` or fold over def bodies? | RESOLVED | def bodies: the Sheet fold is empty for every registry-imported program today and too wide over a module that binds what it serves (probe D), and `parse.chiral:806-807` places the port list below the imports. The kernel comment at `kernel.chiral:171-172` is amended at build to say so |""")

# Q7
rep("they are crossings by their own declaration (`lib/ports/fd.port:26-31`)",
    "they are crossings by their own declaration (`lib/ports/fd.port:24-32`)")

# ledger row check text
rep("""Check: phase 4 gains a check-time refusal of `(ports fd-close)` over `(fd-close (adopt-fd 9))` naming `adopt-fd` and `compile-main`, the three alias fixtures refused at check, each naming a crossing outside its set (the walk takes a head before its arguments, so `fd-close` precedes `adopt-fd`), and `(ports put)` over `ports/stdio` admitted; phase 5 runs the three alias fixtures against a blob with the check-time gate poisoned off and wants H8's refusal naming the crossing called; mutants, each with its pinned red set: the check-time gate returning ok (phase 4's four refusals go green), the gate folding `Sheet.crossings` (phase 4's `ports/stdio` admission is refused), H8 re-keyed on the wrapper label (phase 5's three alias rows emit), erase calling the wrapper directly (phase 5's positive rows refuse); BUILD RULE `C1 == C2` |""",
"""Check: phase 4 gains a check-time refusal of `(ports fd-close)` over `(fd-close (adopt-fd 9))` naming `adopt-fd` and `compile-main`, the three alias fixtures refused at check, each naming a crossing outside its set (the walk takes a head before its arguments, so `fd-close` precedes `adopt-fd`), every refusal pinned on the Reason's text, which names the def and H8's does not, and two admissions: `(ports put)` over `ports/stdio`, and probe D's root module binding `print` and `put` under `(ports put)`; phase 5 builds one compiler from its base blob with the check-time gate switched off by a `sed` over that blob, the way its `poison` rows build theirs (`syscall-manifest.sh:71-102`), runs it through `CHIRALITY_COMPILE` (`bin/chirality:56`), and moves to it the three H8 refusals `:138`, `:142`, `:161`, beside the three alias fixtures, each wanting H8's refusal naming the crossing called; every phase 5 mutant is one more `sed` expression over that same blob, so it reaches both compilers; mutants, each with its pinned red set: the check-time gate returning ok (phase 4's four refusals), the gate folding `Sheet.crossings` (phase 4's four refusals and probe D's admission), H8 re-keyed on the wrapper label (phase 5's three alias rows), erase calling the wrapper directly (phase 5's profiled positive rows `:135`, `:151`, `:157` and its six gate-off rows, the around-the-entry text carrying no "outside the declared profile port set"); BUILD RULE `C1 == C2` |""")

# size lines
rep("""  - `lib/lowering/compile-emit.chiral`, about 30 changed: H8 over entries, the
    around-the-entry arm, the message, link-on-use of the entries in""",
"""  - `lib/lowering/compile-emit.chiral`, about 30 changed: H8 over entries, the
    around-the-entry arm under a declared profile, the message with the object
    fn carrying the call, link-on-use of the entries in""")
rep("""  - `tools/test/profile-target.sh`, about 45: four rows and two mutants.
  - `tools/test/syscall-manifest.sh`, about 55: the poisoned-off blob, three rows
    and two mutants.""",
"""  - `tools/test/profile-target.sh`, about 50: six rows and two mutants.
  - `tools/test/syscall-manifest.sh`, about 65: the gate-off compiler, three
    alias rows, three moved rows re-pinned, and two mutants.""")
open(p, "w").write(s)
print("ok")
