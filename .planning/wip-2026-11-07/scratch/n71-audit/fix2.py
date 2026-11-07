import sys
p = "/workspace/chirality/docs/arcs/parts/enforcement-N71.md"
t = open(p).read()
def rep(old, new, n=1):
    global t
    c = t.count(old)
    if c != n:
        sys.exit(f"count {c} != {n} for: {old[:80]}")
    t = t.replace(old, new)

rep("""gives 52; the `(pair "…"` keys of `crossing-wraps.chiral` give 44; the difference
is PRB-136's thirteen.""",
"""gives 52; the `(pair "…"` keys of `crossing-wraps.chiral` give 44; the port names
with no key are PRB-136's thirteen, and five keys, `close`, `poll`, `raw-proc-spawn`,
`run-elf` and `wait`, name no port extern.""")

rep("""  each text its port's declaration. `load-extern-honest` replaces""",
"""  each text its port's declaration, and the twelve types those texts name beyond
  `E262`'s pins become pins at their ports' texts: `Clock`, `Timer`, `Env`, `Pty`,
  `TimeR`, `SleepR`, `EnvR`, `PtyReadR`, `Poll2R`, `AccR`, `LisR`, `SendFdR`, since
  `E262`'s T5 wants a pin for every type a row's text spells
  (`E262-one-table-every-compiler-known-SPEC.md:288-289`). `load-extern-honest` replaces""")

rep("""- **Costs:** twelve rows, one constructor, and an arm for it in every `case` over
  `KFam` (`E262`'s projections, `erase-prim` `:64`, `lowerable-prim?` `:65`). It""",
"""- **Costs:** twelve rows, twelve pins, one constructor, and an arm for it in every
  `case` over `KFam` (`E262`'s projections, `erase-prim` and `lowerable-prim?`,
  `E262-one-table-every-compiler-known-SPEC.md:64`, `:65`). It""")

rep("""`WANT_L` moves with it (`extern-honesty.sh:31`) |""",
"""`WANT_L` moves with it (`extern-honesty.sh:31`), and so do `E262`'s Phase 62 H rows, which read `E204`'s text (`E262-one-table-every-compiler-known-SPEC.md:280-282`) |""")

rep("""wiring is GAP-36's. `E261-port-gate-SPEC.md:39-40` and `:360` attribute that work to N71 and stay non-goals either way. N71 makes `sig-prim-crosses` (`kernel.chiral:405-406`) true for every loaded declaration of the twelve, the key `E261` reads (`E261-port-gate-SPEC.md:67`) |""",
"""wiring is GAP-36's. `E261`'s SPEC now reads the same: judging the thirteen is N71's, which writes no `crossing-wraps` row, and their wiring GAP-36's (`E261-port-gate-SPEC.md:39-41`, `:360-362`). N71 makes `sig-prim-crosses` (`kernel.chiral:405-406`) true for every loaded declaration of the twelve, the key `E261` reads (`E261-port-gate-SPEC.md:68`) |""")

rep("""no elaboration; the twelve unwired port crossings are rows at their ports' texts; E262's judge""",
"""no elaboration; the twelve unwired port crossings are rows at their ports' texts, and the twelve types those texts name beyond E262's pins are pins at theirs; E262's judge""")

rep("""**A pure declaration of a tree crossing is refused, wrapped or not.** One KFam constructor and twelve rows in E262's leaf,""",
"""**A pure declaration of a tree crossing is refused, wrapped or not.** One KFam constructor, twelve rows and twelve pins in E262's leaf,""")
rep("""every crossing row's text crossing; mutants:""",
"""every crossing row's text crossing, and its H rows at the new text; mutants:""")

rep("""- **Size:** about 100 lines over 6 files: `lib/lowering/tal/known-externs.chiral`
  (`E262`'s leaf), twelve rows and a constructor, about 20;""",
"""- **Size:** about 140 lines over 6 files: `lib/lowering/tal/known-externs.chiral`
  (`E262`'s leaf), twelve rows, twelve pins and a constructor, about 55;""")
rep("""  `prog/gate-known-extern.chiral`, three totality rows, about 35;""",
"""  `prog/gate-known-extern.chiral`, three totality rows and the H rows re-pinned,
  about 40;""")
open(p, "w").write(t)
print("ok")
