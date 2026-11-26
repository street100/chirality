# wip 2026-11-26: E373 SPEC audit, stopped

The queue's last word on `E373` is "SPEC drafted (`829378f7`, Phase 171), audit
running". The audit's fixes were found uncommitted in the main checkout on
2026-11-26 with no agent live: 64 lines added and 22 removed in
`docs/elements/specs/E373-captured-child-stream-accumulates-linear-SPEC.md`,
starting with "Audited at `1c63679e` by reading alone".

They are saved here unfinished, not committed to the SPEC, because the audit
did not report PASS.

- `E373-spec-audit-partial.patch`: the stopped audit's edits, against the
  SPEC as committed at `829378f7`. `git apply` it to resume.

Resume: re-run the SPEC audit on `E373` from the patched SPEC, or from scratch.
