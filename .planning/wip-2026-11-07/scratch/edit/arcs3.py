import sys
R = '/workspace/chirality/'
def sub(text, old, new, count=1):
    n = text.count(old)
    if n != count:
        sys.exit(f'match count {n} != {count} for: {old[:90]!r}')
    return text.replace(old, new)
def insert_after_line(text, prefix, newrow):
    lines = text.split('\n')
    idx = [i for i, l in enumerate(lines) if l.startswith(prefix)]
    if len(idx) != 1: sys.exit(f'prefix {prefix} matched {len(idx)}')
    lines.insert(idx[0] + 1, newrow)
    return '\n'.join(lines)
def rw(path, fn):
    p = R + path
    t = open(p).read()
    open(p, 'w').write(fn(t))
    print(path, 'ok')
P = '`tools/test/samples/punch/'

SC7 = ("| `syscall-custody/SC7` | H8's port set keyed on the crossing name, so a profile admits exactly the crossings it names. "
"`records/lenses/problems.md` PRB-135. `ports->wrappers` (`lib/lowering/compile-emit.chiral:225-230`) turns each permitted port into its wrapper label "
"and `xw-instr` (`:232-238`) compares the label each `ti-call` names, so every crossing sharing a wrapper is admitted with the one named: "
"`close`, `sock-close`, `lsock-close` and `fd-close` all route to `nb-sys-close` (`lib/lowering/tal/crossing-wraps.chiral:21`, `:42-44`), "
"and `poll` and `nb-poll` to `nb-sys-poll` (`:23-24`). The refusal names the wrong crossing as well: `cw-extern-of` (`compile-emit.chiral:217-219`) "
"maps the offending wrapper back to the first row that carries it, and that name is the text at `:357`. "
"Measured 2026-11-06 by the punch run: `(ports sock-close put)` admits `fd-close` and closes stdout, `(ports nb-poll)` admits `poll`, "
"and two profiles intersecting to `{sock-close}` still admit `fd-close` "
f"({P}runs_profile_wrapper_alias_close.prog`, `runs_profile_wrapper_alias_intersect.prog`, `runs_profile_wrapper_alias_poll.prog`). "
"**Wanted**: the port set compared on the crossing each call reaches, the three fixtures refused under phase 5, and the refusal naming the crossing called. "
"**Blocking condition**: none measured. `SC6` moves the same judgment to check time and inherits this keying unless it reads crossing names "
"| G2 | law | connect | 3 | open | `unminted` |")
def sc(t):
    t = sub(t, "and called at `:299` | ENFORCED |",
        "and called at `:299` | ENFORCED. ⚑ *2026-11-06: falsified for aliased wrappers. H8 compares wrapper labels, so a crossing outside the port set that shares a wrapper with one inside it is admitted (`syscall-custody/SC7`).* |")
    t = insert_after_line(t, "| `syscall-custody/SC6` |", SC7)
    t = sub(t, "Six rows. `SC1` to `SC5` hold one element each, every one minted before this\nfile and homed by no roster until 2026-09-14. `SC6`, opened 2026-10-01, is\n`unminted`.",
        "Seven rows. `SC1` to `SC5` hold one element each, every one minted before this\nfile and homed by no roster until 2026-09-14. `SC6`, opened 2026-10-01, and\n`SC7`, opened 2026-11-06, are `unminted`.")
    t = sub(t, "Run 2026-09-14 against the table above, and re-run 2026-10-01 when `SC6`\nopened.",
        "Run 2026-09-14 against the table above, re-run 2026-10-01 when `SC6`\nopened, and again 2026-11-06 when `SC7` opened.")
    t = sub(t, "1 and 2 by `SC1`, 3 by `SC2` and `SC6`, 4 by",
        "1 and 2 by `SC1`, 3 by `SC2`, `SC6` and `SC7`, 4 by")
    t = sub(t, "- **Every row serves a requirement.** All six name at least one.",
        "- **Every row serves a requirement.** All seven name at least one.")
    return t
rw('docs/arcs/syscall-custody-arc.md', sc)

LE36 = ("| `lowering-and-emit/LE36` | a user def cannot take a label the runtime emits for its data. `records/lenses/problems.md` PRB-131. "
"`first-dup-go` (`lib/lowering/compile-emit.chiral:178-184`), called at `:361`, folds over the image's `TIFn` names, and the allocator's cells are data labels outside that list: "
"`emit-elf-m` looks up `\"heapptr\"` at `:369` and the allocator addresses it through `(a-rel 7 e-ldheap \"heapptr\")` at `lib/lowering/x64/mach.chiral:487`. "
"Measured 2026-11-06 by the punch run: a root defining `(def heapptr ...)` compiles, prints nothing and exits 1, and the same root with the def renamed `hp-ctl` exits 20 "
f"({P}runs_def_named_heapptr.prog`, `control_def_renamed_heapptr.prog`). "
"**Wanted**: the duplicate-label check run over every label the emitted image defines, data cells included, the first fixture refused and its control passing under an assertion. "
"**Blocking condition**: none measured. Beside `LE18`, whose mangling covers object defs by module and names no runtime data label "
"| G4 | law | connect | 5 | open | `unminted` |")
def le(t):
    t = insert_after_line(t, "| `lowering-and-emit/LE35` |", LE36)
    t = sub(t, "Thirty-five rows. Twenty-three carry", "Thirty-six rows. Twenty-three carry")
    t = sub(t, "2026-09-29, and eleven are unminted: `LE24`;", "2026-09-29, and twelve are unminted: `LE24`;")
    t = sub(t, "queue FE2 and [[arcs/enforcement-arc]]'s disposition of the same day; and `LE34`\nand `LE35`, drawn 2026-10-07 for requirement 8 by `records/author-calls.md:708`.",
        "queue FE2 and [[arcs/enforcement-arc]]'s disposition of the same day; `LE34`\nand `LE35`, drawn 2026-10-07 for requirement 8 by `records/author-calls.md:708`;\nand `LE36`, drawn 2026-11-06 for requirement 5 from PRB-131.")
    t = sub(t, "were drawn, and re-run 2026-10-07 when requirement 8, `LE34` and `LE35` were\ndrawn.",
        "were drawn, re-run 2026-10-07 when requirement 8, `LE34` and `LE35` were\ndrawn, and re-run 2026-11-06 when `LE36` was drawn.")
    return t
rw('docs/arcs/lowering-and-emit-arc.md', le)

SU19 = ("| `substrate-floor/SU19` | `i64->str` at `INT_MIN` stays inside its cell. `records/lenses/problems.md` PRB-78, whose element field reads UNASSIGNED and names this arc as the one that owes a row (`:1107`). "
"`nb-i64s` (`lib/lowering/tal/bytes.chiral:294`) negates a negative input as `0 - n`, which leaves `INT_MIN` negative, so the digit count comes out 1 and `nb-fill` writes past a two-byte cell. "
"Re-measured 2026-11-06 by the punch run: `(i64->str -9223372036854775808)` dies on `SIGSEGV`, exit 139 "
f"({P}runs_i64str_int_min_segv.prog`), and `str->i64 \"9223372036854775808\"` reaches the same crash. "
"**Wanted**: `INT_MIN` printed as its twenty-character decimal, under an assertion beside the `-9223372036854775807` control PRB-78 records. "
"**Blocking condition**: none measured. `SU7` asserts the wrap and `SU8` the cell header, and this row is the routine that trusts the wrap "
"| S3 | primitive | bind | 1 | open | `unminted` |")
def su(t):
    t = insert_after_line(t, "| `substrate-floor/SU18` |", SU19)
    t = sub(t, "Eighteen rows. Sixteen carry an element minted long before this file and homed\nby no roster until now. `SU17` and `SU18` opened 2026-10-01 from the\nfull-enforcement cascade and read `unminted`.",
        "Nineteen rows. Sixteen carry an element minted long before this file and homed\nby no roster until now. `SU17` and `SU18` opened 2026-10-01 from the\nfull-enforcement cascade and `SU19` 2026-11-06 from PRB-78, and all three read `unminted`.")
    t = sub(t, "Run 2026-09-18 against the table above, and re-run 2026-10-01 when `SU17` and\n`SU18` opened.",
        "Run 2026-09-18 against the table above, re-run 2026-10-01 when `SU17` and\n`SU18` opened, and again 2026-11-06 when `SU19` opened.")
    t = sub(t, "1 by `SU1` through `SU14`, `SU17` and `SU18`;", "1 by `SU1` through `SU14`, `SU17`, `SU18` and `SU19`;")
    return t
rw('docs/arcs/substrate-floor-arc.md', su)

N71 = ("| `enforcement/N71` | extern honesty keyed on what a crossing is, so a port extern with no `crossing-wraps` row is judged too. `records/lenses/problems.md` PRB-136. "
"`load-extern-honest` (`lib/module/loader.chiral:467-474`) refuses a pure spine only when `cw-lookup crossing-wraps` finds the name, so an extern without a row passes declared `->`. "
"Counted 2026-11-06: of the 52 externs `lib/ports/*.port` declares, 13 carry no row in `lib/lowering/tal/crossing-wraps.chiral`: "
"`adopt-fd`, `adopt-pty`, `env-close`, `env-open`, `env-view`, `poll2`, `pty-close`, `pty-read`, `sleep-ms`, `sock-accept`, `sock-listen`, `sock-send-fd` and `time-mono`. "
"`adopt-fd` lowers to `nb-id` (`lib/lowering/tal/erase.chiral:120`) and issues no syscall; none of the other twelve appears as a quoted name in any `lib/` `.chiral` file, "
"so a `->` redeclaration of one, `time-mono` in the punch run, passes extern honesty and stops only at `extern does not lower`. "
"**Wanted**: the honesty judgment taken over every extern a `.port` declares, a `->` `time-mono` refused under phase 37 beside its existing rows. "
"**Blocking condition**: none measured. `N70`'s one table of compiler-known names is a candidate carrier, and the choice is the design's "
"| effect | law | connect | 1 | open | `unminted` |")
def en(t):
    t = insert_after_line(t, "| `enforcement/N70` |", N71)
    t = sub(t, "N58, N59, N60, N61, N62, N67 and N70; 2 by", "N58, N59, N60, N61, N62, N67, N70 and N71; 2 by")
    return t
rw('docs/arcs/enforcement-arc.md', en)
