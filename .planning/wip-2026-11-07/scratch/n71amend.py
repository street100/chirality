import sys
p = sys.argv[1]
s = open(p).read()
n0 = s.count("\n")
def rep(old, new):
    global s
    assert s.count(old) == 1, old[:60]
    s = s.replace(old, new)

rep("""`(extern time-mono (-> I64 I64))` is refused with E204's judgment under
  Phase 37, beside L1 to L4, and the set""",
"""`(extern time-mono (-> I64 I64))` is refused with E204's judgment under
  Phase 62, beside `E262`'s H rows (⚑ *read "Phase 37, beside L1 to L4" until 2026-11-07; §5 row 10*), and the set""")

rep("""| 10 | Phase | RESOLVED: L rows in Phase 37, totality rows in `E262`'s Phase 62 judge | the row names Phase 37; Phase 62 already reads totality off the leaf's text (`docs/elements/ledger.md:515`) |""",
"""| 10 | Phase | RESOLVED: every new honesty row, totality row and mutant in `E262`'s native Phase 62 judge; Phase 37 changes at `WANT_L` and M1's needle alone, M1's red set staying L1 to L4 | `records/author-calls.md:546`: no new gate is written in shell, and Phase 37 judges in shell (`extern-honesty.sh:66-75`, `:197-212`); Phase 62 already reads totality off the leaf's text (`docs/elements/ledger.md:515`) and holds L1 to L4's twins as H rows; `E269`'s SPEC kept its rows out of its shell phase on the same ruling (`E269-default-arm-SPEC.md:59`, `:80-81`). ⚑ *This row read "L rows in Phase 37, totality rows in `E262`'s Phase 62 judge", on the roster row's naming Phase 37, until 2026-11-07, when `E274`'s audited SPEC (§2, `:74`) placed them under `:546`.* |""")

rep("""Check: Phase 37 rows for a pure time-mono with no Clock in scope, a pure sleep-ms, a pure sock-listen, a pure pty-read, L1 to L4 at the new text, and a => time-mono control loading at its port text; Phase 62 judge rows for every lib/ports extern having a row, no kf-unwired row a lowering key, every crossing row's text crossing, and its H rows at the new text; mutants: M1 re-aimed with its red set grown by the new rows, honesty reading kf-cross alone reddening exactly the new rows, one unwired row dropped reddening the port totality row; BUILD RULE C1 == C2 | enforcement/N71, PRB-136, E204, E262 | SH |`""",
"""Check: Phase 62 judge rows for a pure time-mono with no Clock in scope, a pure sleep-ms, a pure sock-listen, a pure pty-read, a => time-mono control loading at its port text, every lib/ports extern having a row, no kf-unwired row a lowering key, every crossing row's text crossing, and its H rows at the new text; Phase 37's L1 to L4 at the new text; mutants: honesty reading kf-cross alone reddening exactly the new rows, one unwired row dropped reddening the port totality row, M1 re-aimed with its red set L1 to L4; BUILD RULE C1 == C2 | enforcement/N71, PRB-136, E204, E262 | SH |` ⚑ *The check read Phase 37 rows for the four pure crossings and the control, and M1's red set grown by them, until 2026-11-07 (§5 row 10).*""")

rep("""- **Size:** about 140 lines over 6 files: `lib/lowering/tal/known-externs.chiral`""",
"""- **Size:** about 140 lines: `lib/lowering/tal/known-externs.chiral`""")
rep("""  `prog/gate-known-extern.chiral`, three totality rows and the H rows re-pinned,
  about 40;
  `tools/test/extern-honesty.sh`, five rows, `WANT_L`, M1's needle and one mutant,
  about 30. Basis: `E262`'s SPEC sizes per file and Phase 37's row form
  (`extern-honesty.sh:102-110`, `:214-221`). Compiler source, so the build rule
  applies; no emitter changes, so `C1 == C2` is expected.""",
"""  Phase 62, `prog/gate-known-extern.chiral` with its roots under `tools/test/samples/`
  and `tools/test/known-extern.sh`, five honesty rows, three totality rows, the H rows
  re-pinned and one mutant, about 67; `tools/test/extern-honesty.sh`, `WANT_L` and M1's
  needle, about 3. Basis: `E262`'s SPEC sizes per file and Phase 62's row form
  (`E262-one-table-every-compiler-known-SPEC.md:223-229`, `:280-306`). Compiler source, so the build rule
  applies; no emitter changes, so `C1 == C2` is expected. ⚑ *The size put five rows and one mutant in `extern-honesty.sh`, about 30, and three totality rows in the judge, about 40, over 6 files, until 2026-11-07 (§5 row 10); `E274`'s SPEC §3 step 1 sizes the build at about 75 lines of compiler and 125 of gate and roots, with three mutants more.*""")
assert s.count("\n") == n0, (n0, s.count("\n"))
open(p, "w").write(s)
print("ok", n0)
