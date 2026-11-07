p = "/workspace/chirality/records/lenses/problems.md"
t = open(p, encoding="utf-8").read()
n0 = t.count("\n")
R = []
def rep(a, b):
    global t
    assert t.count(a) == 1, a[:70]
    t = t.replace(a, b)

# (1) PRB-130 span
rep("`lib/typing/kernel.chiral:1527-1536` at `3c373a40` (`:1476` at `b2386127`), called from `:1521`",
    "`lib/typing/kernel.chiral:1527-1535` at `3c373a40` (`:1476` at `b2386127`), called from `:1521`")
rep("joins its usage (`kernel.chiral:1527-1536`).", "joins its usage (`kernel.chiral:1527-1535`).")
rep("`lib/typing/kernel.chiral:1521`, `:1527-1536`\n", "`lib/typing/kernel.chiral:1521`, `:1527-1535`\n")

# fixtures now present: PRB-132
rep(" The named fixture `tools/test/samples/punch/runs_entry_refinement_trusted.prog` was absent from the tree when this row was written, so the run used the probe the fixture is taken from, `r09_entry_refined.chiral`, whose program is the one above.",
    " The program is `tools/test/samples/punch/runs_entry_refinement_trusted.prog`.")
rep("- evidence: `tools/test/samples/punch/runs_entry_refinement_trusted.prog`, to be added; the probe source at `/tmp/claude-0/-workspace-chirality/294b32ac-ed81-436c-ae2b-3410918ebd27/scratchpad/emit/p/r09_entry_refined.chiral`\n",
    "- evidence: `tools/test/samples/punch/runs_entry_refinement_trusted.prog`\n")

# PRB-133
rep(" Nothing refuses the empty type where it is written. The named fixture `tools/test/samples/punch/reject_uninhabitable_refinement.prog` was absent from the tree when this row was written, so the run used its probe `r20_empty_entry.chiral`, the program above.",
    " Nothing refuses the empty type where it is written. `tools/test/samples/punch/reject_uninhabitable_refinement.prog` gives the empty type to a def `q` that passes its argument to `p`, and checks OK at exit 0. The entry form above is the rule probes' `r20_empty_entry.chiral`.")
rep("- evidence: `tools/test/samples/punch/reject_uninhabitable_refinement.prog`, to be added; the probe source at",
    "- evidence: `tools/test/samples/punch/reject_uninhabitable_refinement.prog`; the entry probe at")

# PRB-134
rep(" The named fixtures `tools/test/samples/punch/reject_positivity_the_annotation.prog` and `reject_positivity_the_in_param.prog` were absent from the tree when this row was written, so the runs used their probes `n06_via_ann.chiral` and `n10_param_via_ann.chiral`, the two programs above.",
    " The two programs are `tools/test/samples/punch/reject_positivity_the_annotation.prog` and `reject_positivity_the_in_param.prog`.")
rep("- evidence: `tools/test/samples/punch/reject_positivity_the_annotation.prog`, `tools/test/samples/punch/reject_positivity_the_in_param.prog`, both to be added; the probe sources at `/tmp/claude-0/-workspace-chirality/294b32ac-ed81-436c-ae2b-3410918ebd27/scratchpad/emit/p/n06_via_ann.chiral`, `n10_param_via_ann.chiral`; ",
    "- evidence: `tools/test/samples/punch/reject_positivity_the_annotation.prog`, `tools/test/samples/punch/reject_positivity_the_in_param.prog`; ")

# (2) PRB-136 split
rep(" The rule probes counted twelve. The thirteenth, `adopt-fd`, lowers through the `prim2lib` row `\"adopt-fd\"` to `nb-id` (`lib/lowering/tal/erase.chiral:120`) and sits outside E204's lookup the same way. The other twelve are the port half of GAP-36's sixteen.",
    " The thirteen split in two. `adopt-fd` lowers through the `prim2lib` row `\"adopt-fd\"` to `nb-id` (`lib/lowering/tal/erase.chiral:120`) and sits outside E204's lookup all the same. The other twelve are named by no string row in any `.chiral` file under `lib/`, so no table lowers them, though `lib/capability/session.chiral`, `lib/runtime/poll.chiral` and `lib/runtime/supervisor.chiral` call some of them. The rule probes counted those twelve, and they are the port half of GAP-36's sixteen.")

# (3) PRB-78 element field
rep("- element:  UNASSIGNED. No roster row holds it, re-checked 2026-09-23.",
    "- element:  `substrate-floor/SU19`, set 2026-11-06. Before that UNASSIGNED: no roster row held it, re-checked 2026-09-23.")
rep(" **2026-11-06:** `substrate-floor/SU19` now holds it. The rule probes reproduced it at `b2386127`, exit 139, as the fixture `tools/test/samples/punch/runs_i64str_int_min_segv.prog`. That file was absent from the tree when this was written, and its probe, `(put (i64->str -9223372036854775808))` after a `(put \"before\\n\")`, re-ran at `3c373a40` to print `before` and die with SIGSEGV, exit 139.",
    " **2026-11-06:** `tools/test/samples/punch/runs_i64str_int_min_segv.prog` reproduces it at `b2386127`, exit 139, and re-ran at `3c373a40` to print `before` and die with SIGSEGV, exit 139. `substrate-floor/SU19` holds it.")
assert t.count("\n") == n0
open(p, "w", encoding="utf-8").write(t)
print("ok")
