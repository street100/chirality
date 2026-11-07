import sys
root = "/workspace/chirality/"
S = "/tmp/claude-0/-workspace-chirality/294b32ac-ed81-436c-ae2b-3410918ebd27/scratchpad/rows/"

def append_to_line(path, lineno, prefix, text):
    p = root + path
    lines = open(p, encoding="utf-8").read().split("\n")
    i = lineno - 1
    assert lines[i].startswith(prefix), (path, lineno, lines[i][:80])
    lines[i] = lines[i].rstrip() + text
    open(p, "w", encoding="utf-8").write("\n".join(lines))

prb101 = (" **2026-11-06, later: the narrowing is falsified.** At `3c373a40`, `bin/chirality check` prints OK at exit 0 on "
 "`tools/test/samples/punch/reject_unbound_linear_drop_at_omega.prog`, where `(drop Fd (adopt-fd 5))` takes the fresh `Fd` at an ω type parameter and drops it, "
 "on `reject_unbound_linear_used_twice.prog`, where `use2` applies a linear consumer twice to one `(adopt-fd 5)`, "
 "and on `reject_partial_app_bound_omega.prog`, where `(cl2 (adopt-fd 5))` is bound at an ω let and applied twice. "
 "The first two build no closure at all, and the third is a partial application. "
 "The shape is any never-bound call result at an ω seat, including a type variable instantiated at a linear type, which is PRB-127's case.")
cn02 = (" **2026-11-06, later: the narrowing is falsified.** `tools/test/samples/punch/reject_unbound_linear_drop_at_omega.prog`, "
 "`reject_unbound_linear_used_twice.prog` and `reject_partial_app_bound_omega.prog` each check OK at exit 0 at `3c373a40`, and they escape with no returned closure: "
 "the first two build none and the third is a partial application bound at an ω let. "
 "The shape is any never-bound call result at an ω seat, including a type variable instantiated at a linear type. "
 "`records/lenses/problems.md` PRB-101 carries the three programs.")
prb16 = " **2026-11-06:** a second miss, a field type written under `the`, is PRB-134."
prb78 = (" **2026-11-06:** `substrate-floor/SU19` now holds it. The rule probes reproduced it at `b2386127`, exit 139, as the fixture "
 "`tools/test/samples/punch/runs_i64str_int_min_segv.prog`. That file was absent from the tree when this was written, and its probe, "
 "`(put (i64->str -9223372036854775808))` after a `(put \"before\\n\")`, re-ran at `3c373a40` to print `before` and die with SIGSEGV, exit 139.")

append_to_line("records/lenses/problems.md", 1429, "- measured: **narrowed 2026-11-06 by", prb101)
append_to_line("records/lenses/problems.md", 222, "- measured: two mutually-referencing", prb16)
append_to_line("records/lenses/problems.md", 1107, "- element:  UNASSIGNED.", prb78)
append_to_line("records/concurrency.md", 33, "- measured: five probes.", cn02)

for path, src in (("records/lenses/problems.md", "prb.md"), ("records/lenses/gaps.md", "gap.md")):
    p = root + path
    body = open(p, encoding="utf-8").read()
    assert body.endswith("\n")
    add = open(S + src, encoding="utf-8").read()
    open(p, "w", encoding="utf-8").write(body + add)
print("ok")
