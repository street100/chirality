import sys
p = sys.argv[1]
s = open(p).read()
def rep(old, new, count=1):
    global s
    n = s.count(old)
    if n != count:
        sys.exit(f"anchor count {n} != {count}: {old[:70]!r}")
    s = s.replace(old, new)
rep("status: draft\n", "status: audited\n")
rep("`bin/chirality:21-23`, `:54-58`; `tools/test/run-tests.sh:45-47`",
    "`bin/chirality:21-23`, `:55-59`; `tools/test/run-tests.sh:48-50`")
rep("`tools/test/run-tests.sh:354-356`", "`tools/test/run-tests.sh:357-359`", 2)
rep("`tools/test/run-tests.sh:345-350`", "`tools/test/run-tests.sh:350-353`")
rep("""   converges at the same generation and the same size as `e0` and `s0`, and
   only the output sweep convicts it.""",
"""   converges at the same generation and the same size as `e0` and `s0`, and
   only the output sweep convicts it. Sizes move in 4,096 B steps (`p1` and
   `n1` sit 4,096 B and 16,384 B off `s0`), so equal size says little; the
   byte comparison and the sweep carry the reading.""")
rep("(`prog/optimizer-census.prog:34-37`),",
    "(`prog/optimizer-census.prog:4-6`, the loop at `:132-140`),")
rep("""  and the shipping compiler gains an input beyond its blob. A stray variable""",
"""  and the shipping compiler gains an input beyond its blob. Read from a file
  or a header line on fd 0 instead, the stub stays as it is and the other
  costs stand: an input beyond the blob, a parse, and a set any caller of the
  shipping binary can choose. A stray variable""")
rep("""grading residency (`p-param`) measures the cost that "only when a tier forces a cost" waits on and ships nothing |""",
"""grading residency (`p-param`) measures the cost that "only when a tier forces a cost" waits on and ships nothing. No row in `records/author-calls.md` carries the `(regs …)` decision, which stands only in `OPTIMIZATIONS-TODO.md`, so registering it there is owed, a clerical step for the session |""")
rep("""compiles `prog/compiler.prog`'s blob byte-identically to `bin/chirality-bin` compiling it | The two binaries differ by their roots, so the row compares what each emits. It is one build and two compiles, about 9 to 14 s at §2's rate |""",
"""compiles `prog/compiler.prog`'s blob byte-identically to the shipping root `prog/compiler.prog` at its agreed generation built from the same tree; `bin/chirality-bin` stands in for that generation only where it is that generation | The two binaries differ by their roots, so the row compares what each emits. §2 measured the tracked binary's `C1` differing from `C2` at char 98 under other lanes' hunks, so a row read against `bin/chirality-bin` itself goes red with a correct switch whenever the tree is ahead of the promotion. It is one build and two compiles, plus the shipping series where the tracked binary is not that generation, about 9 to 14 s each at §2's rate |""")
rep("""its judge native under `records/author-calls.md:545-546` |""",
"""its judge native under `records/author-calls.md:545-546`. The grade's three readings are computed by that judge, and the shell front end builds and runs only, as `tools/test/closure-dispatch.sh:4-9` does: `:546` stops the shell tier growing |""")
rep("the grading root at shipping-passes compiling prog/compiler.prog's blob byte-identically to bin/chirality-bin;",
    "the grading root at shipping-passes compiling prog/compiler.prog's blob byte-identically to the shipping root's agreed generation built from the same tree;")
rep("the grade as a mode of the gate's front end. Check:",
    "the grade as a mode of the gate's front end, which builds and runs while the judge computes the three readings (records/author-calls.md:546). Check:")
rep("""mode, about 150 in shell, on the basis of""",
"""mode, about 150 in shell that builds and runs and compares nothing, on the basis of""")
rep("""and fixpoint a compiler from a scratch tree in about 55 lines; the judge about
  80, three fixtures""",
"""and fixpoint a compiler from a scratch tree in about 55 lines; the judge about
  80 plus the grade's three readings, which the SPEC re-counts; three fixtures""")
open(p, "w").write(s)
print("ok")
