---
node: records-syscall-custody
layer: navigation
related: [records/README, arcs/syscall-custody-arc, arcs/tool-authority-arc, goals/enforcement, bug-classes, status-ledger, index]
status: current
updated: 2026-10-01
---

# Syscall custody arc

Every row is a claim [[arcs/syscall-custody-arc]] makes, beside what was
measured against it. The prefix is `SC`. [[records/README]] fixes the six fields
and the rule that a row whose `checked:` date predates the last change to the
files it cites is unverified.

### SC-01 the full-enforcement cascade names a check-time port refusal this roster did not hold

- state:    FIXED
- claim:    `docs/arcs/syscall-custody-arc.md` read five rows, quoted [[goals/enforcement]] condition 1 as "A capability sits at ENFORCED, or its ledger row says why it does not", cited `SC1`'s call site at `lib/lowering/compile-emit.chiral:296`, and held no row for refusing a crossing outside a profile's port set at check time
- measured: only the arc moves. The goal's condition 1 now reads every class in [[bug-classes]] and every capability in [[status-ledger]]. `compile-emit.chiral:296` is a comment; `ck-tiprog` is called at `:353` and `manifest-offender` at `:356`, inside `emit-elf-m`. Probe 2026-10-01: `bin/chirality check` on a `(profile Muted (ports put) ...)` program calling `print` exits 1 with "E76 profile REFUSED emit", because `check` compiles and discards (`bin/chirality:173`); the kernel admits the program and H8 refuses in the emit pass, as text. The profiles ride the checked `Sig` (`lib/typing/kernel.chiral:245`) and `crossings-of` derives each module's bound crossings (`lib/module/loader.chiral:219`); `cat-fenced` is at `lib/module/loader.chiral:295`. Against queue row FE6's second half, [[bug-classes]] `:55`, `:396`, `:397` and the tool-authority handoff (`056b993`), 8 items disposed one per line in the arc's resume entry. RESCOPE: `SC6` opens, `SC1`'s citation is corrected, the count line reads six, the goal line quotes the widened condition. `SC6` names its seam with `tool-authority/TA12` and `TA15` and takes neither. Requirement 3 is owed text that reaches `SC6`
- evidence: .planning/DISPATCH-QUEUE.md:118; docs/definitions/bug-classes.md:55, :301, :396, :397; docs/goals/enforcement.md:27-32; docs/arcs/tool-authority-arc.md:319-358; PRINCIPLES.md:84-85; bin/chirality:160-179; lib/lowering/compile-emit.chiral:258-264, :346-360; lib/lowering/compile-front.chiral:353; lib/typing/kernel.chiral:162-169, :245; lib/module/loader.chiral:219-229, :295-301; tools/test/syscall-manifest.sh:138-145
- checked:  2026-10-01
- element:  `syscall-custody/SC6`, state `open`, `unminted`. The next stage is `element-design` on `SC6`
