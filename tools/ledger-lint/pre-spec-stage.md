# Elements built before the SPEC stage

`ledger-lint` check AH reads this file. An element listed here was built before
the pipeline had a SPEC stage, so AH asks it for neither a SPEC nor a design: a
document the pipeline of the day never wrote.

The SPEC stage came into force on the cutoff below. On 2026-07-21 the
conformance map named the pipeline as a worked-example series followed by a
refactor pass, with no SPEC between them. On 2026-07-24 the first spec wave ran
and named the stage, and the oldest SPEC on disk, E50's, carries that date.

cutoff: 2026-07-24

cutoff evidence: `docs/examples/PLAN-2026-07-24-lanes-2-4-specs.md:1`, `docs/examples/PLAN-2026-07-24-lanes-2-4-specs.md:9`, `docs/elements/specs/E50-mutual-lex-termination-SPEC.md:8`, `records/conformance-map.md:10`

This is a list because no rule reaches these elements. Their ledger rows carry
no build date, and the conformance map is the only dated witness. Its rows were
edited after the 2026-07-21 snapshot (`records/conformance-map.md:101` carries
2026-07-28), so a row reading Built there dates nothing by itself. Each entry
below rests on rows that carry no later date. AH checks each entry: its date
must fall before the cutoff, every citation must resolve, and one cited line
must name the element. A failing entry exempts nothing and is reported.

| element | built by | evidence |
|---|---|---|
| E19 | 2026-07-21 | `records/conformance-map.md:111` reads x86-64 as a modular Mach "Built in chirality" in the 2026-07-21 classification (`records/conformance-map.md:9`) |
| E66 | 2026-07-21 | `records/conformance-map.md:156` reads the FSM engine "Built + fully general" and assigns E66 the same day |
| E67 | 2026-07-21 | `records/conformance-map.md:157` reads the manas profile Built and assigns E67 the same day. The EXTEND payload left later as E134, E138 and E139 (`docs/elements/catalog.md:218`) |
| E68 | 2026-07-21 | `records/conformance-map.md:302` assigns backend E68 in the 2026-07-21 catalog extension, and `records/conformance-map.md:117` reads `lib/backend.chiral` "Built complete" |
