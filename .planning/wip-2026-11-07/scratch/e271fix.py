import sys
p = "/workspace/chirality/docs/elements/specs/E271-refine-empty-SPEC.md"
s = open(p).read()
R = [
# 1 phase number reasoning
("`E260` (64), `E263` (65) and `E266` (66) claim the last numbers in their SPECs, so this one is 67 |",
 "`E269` (67), `E270` (68), `E272` (70) and `E273` (71) claim numbers in their SPECs and `E274` places its rows in `E262`'s Phase 62, so this one is 69, the first free |"),
# 2 step 0 phase check
("no `run_phase 67` in `run-tests.sh`", "no `run_phase 69` in `run-tests.sh`"),
# 3 Judg count: E262
("`E270` (specced, unbuilt) adds `jg-entry-type`, so the base count is re-taken at step 0 |",
 "`E270` (specced, unbuilt) adds `jg-entry-type` and `E262` (audited, unbuilt) takes five arms out (`docs/elements/specs/E262-one-table-every-compiler-known-SPEC.md:76`), so the base count is re-taken at step 0 |"),
("46 at `24b3d8d0`, 47 if `E270` has landed. Step 1 writes that number plus one.",
 "46 at `24b3d8d0`, one more if `E270` has landed, five fewer if `E262` has. Step 1 writes\n    that number plus one."),
# 4 qualify file refs in the Phase 12 row
("reaching subdirectories (`:43`); each row is `chirality check` read on exit and needle (`gtf-rej-row`, `:303-324`). Phase 12's mutants edit fixture text and never the compiler (`:43-57`, `gtf-muts` `:452`). A refused punch row is red, and so is a `KNOWN_ACCEPT` entry whose site is gone (`:29-36`) |",
 "reaching subdirectories (`test-floor.sh:43`); each row is `chirality check` read on exit and needle (`gtf-rej-row`, `prog/gate-test-floor.chiral:303-324`). Phase 12's mutants edit fixture text and never the compiler (the judge's header `:43-56`, `gtf-muts` `:452`). A refused punch row is red, and so is a `KNOWN_ACCEPT` entry whose site is gone (the judge's header `:29-36`) |"),
# 5 gtf-ka table re-take and parenthesis
("  - Phase 12 is green with the fixture `known-accept` at `prog/gate-test-floor.chiral:235`;\n",
 "  - Phase 12 is green with the fixture `known-accept` at `prog/gate-test-floor.chiral:235`,\n    one of nine `gtf-ka` rows closed by the parentheses at `:238`. `E260` and `E269`\n    (audited, unbuilt) each remove rows from the same list: if either has landed, re-take this\n    row's line, `:238` and the row count;\n"),
("`KNOWN_ACCEPT` row, `prog/gate-test-floor.chiral:235`, goes. `punch/README.md`",
 "`KNOWN_ACCEPT` row, `prog/gate-test-floor.chiral:235`, goes, and one closing parenthesis\n    leaves the list's last line, `:238`. `punch/README.md`"),
("`; want:` line and eight `KNOWN_ACCEPT` rows; Phase 24",
 "`; want:` line and one `KNOWN_ACCEPT` row fewer than step 0 read (eight at `24b3d8d0`); Phase 24"),
("refused on its `; want:` line with eight\n  `KNOWN_ACCEPT` rows;",
 "refused on its `; want:` line with one\n  `KNOWN_ACCEPT` row fewer than step 0 read;"),
# 6 judge conditions cite :545
("(`records/author-calls.md:546`). Its import closure holds none of",
 "(`records/author-calls.md:545`, `:546`). Its import closure holds none of"),
# 7 M1 R4 measured
("| R1, R2, R3: each compiles. R4: compiles, or fails later on a text that is not the refusal (an unreached extern), recorded at the first run |",
 "| R1 to R4: each compiles. Measured on the base binary, which lacks the rule: all four `chirality compile` at exit 0, R4's extern unreached |"),
# 8 follow-on
("`E270` (specced) also moves Phase\n  24's count.",
 "`E270` (specced) and `E262` (audited)\n  also move Phase 24's count, and `E260` and `E269` (audited) the `gtf-ka` list."),
# 9 probes bullet
("- **Refusals:** none. The status stays `draft`.",
 "- **Refusals:** none. The status stays `draft`.\n- **Probes**, run by the SPEC audit 2026-11-07 with `(ulimit -s unlimited; ORIG_DIR=<dir>\n  bin/chirality check FILE)` on `bin/chirality-bin`, 1,757,560 B, sha256 prefix\n  `17a6769dc042e467`, from §4's six sources written afresh: R1 to R4 answer OK at exit 0 and\n  compile; A1 and A2 compile and exit 42. The sibling arm `jg-refine-i64`, raised by\n  `check-refine` at a `def` domain, a data field and an extern codomain, renders\n  `load: scaffold refinements are over I64 only` at exit 1 at all three, the path the new\n  arm's text takes."),
]
for a, b in R:
    n = s.count(a)
    if n != 1:
        sys.exit(f"needle count {n}: {a[:70]}")
    s = s.replace(a, b)
open(p, "w").write(s)
print("ok", len(R))
