---
node: records-census-readings
layer: record
related: [records/README, decisions/decision-census-gates, goals/enforcement, arcs/enforcement-arc, elements/specs/E208-gate-judge-floor-adopted-native-SPEC]
status: current
updated: 2026-10-08
---

# Census readings

The dated readings of the tree's census gates. A census gate prints its figures
on every run and compares each against the last reading here, so a change shows
as a change and no number is typed by hand
([[decisions/decision-census-gates]] `:44`, `:51`).

**Only a witness writes this file.** The reach census is written by
`bash tools/test/registration.sh --record`: the judge
`prog/gate-registration.chiral` appends the next `CR-reach-<n>` row and, in the
same write, sets the previous one `RETIRED` with a pointer forward. A plain
suite run reads it and writes nothing. Row format and states are
[[records/README]]'s. A row id is `CR-<census>-<n>`.

`measured:` carries `shell=<n> native=<n> reached=<n>` and then every counted
file as `<path>=<lines><r|u>`, `r` reached by a run-set script and `u` not, on
one line, so the next reading prints each node's change. The rule for what is
counted and what is a residue site is the judge's header and E208's SPEC §3
step 7. The residue is `tools/test/census/gate-reach.chiral`.

## Reach (E208, [[goals/enforcement]] condition 5)
