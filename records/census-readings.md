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

### CR-reach-1 the reach census, 2026-10-08

- state:    OPEN
- claim:    chirality's own tooling is chirality's, observed by reach rather than the ratio alone (docs/goals/enforcement.md:61-63, condition 5)
- measured: shell=12930 native=4461 reached=3398 prog/compiler.prog=20r prog/e185-apply-word.prog=124r prog/e186-capture-fields.prog=293r prog/e188-apply-spine.prog=67r prog/e189-widening-multiply.prog=98r prog/e196-encoding-sweep.prog=143r prog/e197-recording-sweep.prog=134r prog/gate-registration.chiral=1365r prog/optimizer-census.prog=225r prog/paren-audit.prog=244u prog/prose-lint.prog=256r prog/resolve.prog=104u prog/shape-census.prog=671u prog/test-runner.prog=135r prog/wield.prog=44u tools/test/samples/e208_floor_judge.chiral=538r tools/test/apply-spine.sh=378r tools/test/apply-word.sh=325r tools/test/arity.sh=598r tools/test/capture-fields.sh=259r tools/test/check-cli.sh=182r tools/test/crypto.sh=403r tools/test/defunc-blame.sh=397r tools/test/diag.sh=333r tools/test/doc.sh=629r tools/test/encoding.sh=306r tools/test/extern-honesty.sh=234r tools/test/face.sh=706r tools/test/gate-judge.sh=132r tools/test/judge.sh=48r tools/test/keccak-p.sh=221r tools/test/linear-mint.sh=512r tools/test/map-integrity.sh=36u tools/test/matcher.sh=593r tools/test/membrane.sh=267r tools/test/mul-widen.sh=435r tools/test/mutant.sh=356r tools/test/opt-census.sh=307u tools/test/pretty.sh=715r tools/test/profile-target.sh=299r tools/test/recording.sh=414r tools/test/registration.sh=88r tools/test/render-doc.sh=582r tools/test/row.sh=781r tools/test/run-tests.sh=462r tools/test/shape-census.sh=379u tools/test/span-over.sh=687r tools/test/syscall-manifest.sh=169r tools/test/tal-check.sh=493u tools/test/transport.sh=204r
- evidence: tools/test/census/gate-reach.chiral and tools/test/registration.sh at 8558982, read by prog/gate-registration.chiral
- checked:  2026-10-08
- element:  E208
