import sys
p = "/workspace/chirality/docs/arcs/parts/checker-core-CK20.md"
s = open(p).read()
R = [
("`is-linear` answers true for such an arrow, so E159's binder rules and E8's field rule hold over closures; the arrow after a linear argument in a curried spine is marked at introduction and elimination. Refuses PRB-101's closure cases, its own probe and `reject_partial_app_bound_omega.prog`, and CK-05's `mk2`; the census over 274 passing targets reddens none |",
 "`is-linear` answers true for such an arrow, so E159's binder rules and the loader's field rule hold over closures outside a seat a type variable opens (`checker-core/CK35`); `conv` and `subtype` compare `m`; the arrow after a linear argument in a curried spine is marked at introduction and elimination. Refuses PRB-101's closure cases, its own probe and `reject_partial_app_bound_omega.prog`, and CK-05's `mk2`; the 2026-09-30 probe kernels for the lam and spine rules reddened none of 274 passing targets |"),
("Check: a gate phase with PRB-101, `mk2`, `reject_partial_app_bound_omega.prog` and the parameter case refused and the in-body single use admitted; BUILD RULE `C1 == C2` |",
 "Check: a gate phase with PRB-101, `mk2`, `reject_partial_app_bound_omega.prog` and the parameter case refused, and the in-body single use and a curried spine over a linear first parameter admitted; four mutants run against it, each with its pinned red set: rule 1's capture test removed (`mk2` and the parameter case lose their refusal), rule 2's `v-pi` arm removed (the partial-application probe checks), rule 3 removed (the curried-spine control is refused), `m` left out of `subtype`'s comparison (PRB-101 checks); BUILD RULE `C1 == C2` |"),
("- **Size:** about 12 files and 200 lines. The field is 40 pattern sites over 10\n  files (`grep -rn '(t-pi \\|(v-pi '` over `lib/` and `prog/`, 2026-09-30),\n  about one line each.",
 "- **Size:** about 14 files and 230 lines. The field is 48 pattern lines over 13\n  files (`grep -rn '(t-pi \\|(v-pi '` over `lib/` and `prog/`, 2026-11-07; 40\n  over 10 on 2026-09-30), about one line each, and the `subtype` comparison one."),
("the `Subject` arm about 8 lines across the tables at\n  `lib/typing/diag.chiral:80-91`, `:173-191`, `:352-365`;",
 "the `Subject` arm about 8 lines, one in the sum at\n  `lib/typing/diag.chiral:80-92` and one in each table that lists\n  `subj-lam-binder` (`:176`, `:193`, `:355`, `:368`, `:393`, `:424`, `:496`);"),
("a gate script\n  with five probes and two controls about 60, plus one `run_phase` line.",
 "a gate script\n  with four probes, two controls and the ledger row's four mutants about 90,\n  plus one `run_phase` line. ⚑ *This read \"five probes and two controls\" against\n  a ledger row naming four and one, and named no mutant, until the DESIGN audit\n  of 2026-11-07.*"),
("  `checker-core/CK15`, `memory-discipline/M9`,",
 "  `checker-core/CK15`, `checker-core/CK35`, `memory-discipline/M9`,"),
("| a roster row for the type variable's linearity | §3's second part and Shape G. PRB-127 names `checker-core` as the candidate and has no owner (`records/lenses/problems.md:1791`) | [[arcs/checker-core-arc]]'s roster, owed by this rescope; that row's `element-design` puts G's spelling to the author |",
 "| a roster row for the type variable's linearity | §3's second part and Shape G. PRB-127's owner line names it (`records/lenses/problems.md:1791`) | ⚑ held: rostered 2026-11-07 as `checker-core/CK35` (`docs/arcs/checker-core-arc.md:235`), its default the open call at `records/author-calls.md:756`; that row's `element-design` puts G's spelling to the author |"),
("is false through a returned closure until this row builds |",
 "is false through a returned closure until this row builds, and through a seat a type variable opens until `checker-core/CK35` builds |"),
]
for a,b in R:
    n = s.count(a)
    if n != 1: sys.exit(f"count {n}: {a[:90]}")
    s = s.replace(a,b)
open(p,"w").write(s)
print("ok")
