import sys
p = "/workspace/chirality/docs/arcs/parts/syscall-custody-SC6.md"
s = open(p).read()
def rep(old, new):
    global s
    n = s.count(old)
    if n != 1:
        sys.exit("anchor count %d: %r" % (n, old[:80]))
    s = s.replace(old, new)

rep("""  - *Variant A2:* the entry as a second label at the wrapper's offset, with
    no body. It saves the entry's frame and jump. The assembler would place it
    unchanged, one more `a-label` in the stream (`lib/lowering/mach/asm-reloc.chiral:49-59`,
    resolved at `:77-81`). What has never met a call target with no `TIFn` is
    the tal floor: the tal checker refuses one, "call: unknown tal function"
    (`lib/lowering/tal/check.chiral:248`), the reference interpreter refuses
    one the same way (`lib/lowering/tal/eval.chiral:170`), and the collision
    refusal `first-dup-go` (`lib/lowering/compile-emit.chiral:177-184`) walks
    `TIFn` names, so an alias label would sit outside it. `ck-tiprog` resolves
    no call target and is not among them.""",
"""  - *Variant A2:* the entry as a second label at the wrapper's offset, with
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
    out of the surface's reach as it keeps A's entry.""")

rep("""A2 saves a few instructions beside a syscall and, for them, puts a call
  target with no `TIFn` in front of two resolvers that refuse one and outside
  the collision check (Shape A2, above).""",
"""Against A2 the ground is narrower than the first draft stated
  (Shape A2, above). A2 saves about 7 + k instructions per crossing call,
  beside a syscall, and adds the image's second call target that no `TIFn`
  defines. A keeps every target object code calls a `TIFn`, so the walks over
  the image's function list see each entry: `ck-tiprog` over the whole image
  (`compile-emit.chiral:383`) checks that an entry holds no `ti-sys`, and
  `first-dup-go` checks its label, at the cost of the instructions and of
  link-on-use for the entries. The design keeps A on that uniformity.""")
rep("arguments, k at most 4 in today's table, beside a syscall;",
    "arguments, k at most 6 in today's table (`nb-sys-mmap`), beside a syscall;")
rep("""  wrapper's arity in `link-lib`, the way `sys-bindings` is built
  (`sys-linkage.chiral:87-93`), and appended""",
"""  wrapper's arity in `link-lib`, the way `sys-bindings` is built
  (`sys-linkage.chiral:87-93`). One wrapper has no arity there:
  `nb-heap-allocated` is a label in the x64 trailing block, not a `TIFn`
  (`lib/lowering/x64/mach.chiral:565-573`), so its entry takes its arity from
  its extern's spine, `(=> Unit I64)` (`lib/ports/process.port`), and the
  SPEC picks which of the two sources every entry reads. Entries are appended""")
open(p, "w").write(s)
print("ok")
