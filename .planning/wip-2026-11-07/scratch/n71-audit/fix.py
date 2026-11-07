import sys
p = "/workspace/chirality/docs/arcs/parts/enforcement-N71.md"
t = open(p).read()
def rep(old, new, n=1):
    global t
    c = t.count(old)
    if c != n:
        sys.exit(f"count {c} != {n} for: {old[:80]}")
    t = t.replace(old, new)

rep("status: draft", "status: audited")
rep("(`docs/banks/attack-position.md:116-120`)", "(`docs/banks/attack-position.md:119-123`)")
rep("| IMPLEMENTED | erase, `sys-linkage`, H8 and the loader (`E261-port-gate-SPEC.md:80`) |",
    "| IMPLEMENTED | erase, `sys-linkage` and the loader (`E262-one-table-every-compiler-known-SPEC.md:59`), H8 (`E261-port-gate-SPEC.md:79`) |")
rep("`E204-extern-honesty-pure-declared-extern-SPEC.md:27-28` | ENFORCED", "`E204-extern-honesty-pure-declared-extern-SPEC.md:26-27` | ENFORCED")
rep("SPEC keeps legal (`:27-28`).", "SPEC keeps legal (`:26-27`).")
rep("`erase.chiral:120`; `E204-extern-honesty-pure-declared-extern-SPEC.md:27-28` |", "`erase.chiral:120`; `E204-extern-honesty-pure-declared-extern-SPEC.md:26-27` |")
rep("""| `E261-port-gate-SPEC.md:67`; `docs/arcs/parts/syscall-custody-SC6.md:318-321` | DESIGNED (`docs/elements/ledger.md:514`) | lists "`crossing-wraps` rows for the thirteen unwrapped port crossings (PRB-136, `enforcement/N71`)" as a non-goal (`E261-port-gate-SPEC.md:39-40`) |""",
    """| `E261-port-gate-SPEC.md:68`; `docs/arcs/parts/syscall-custody-SC6.md:318-321` | DESIGNED (`docs/elements/ledger.md:514`) | lists "judging the thirteen unwrapped port crossings (PRB-136, `enforcement/N71`, which writes no `crossing-wraps` row; their wiring is GAP-36's)" as a non-goal (`E261-port-gate-SPEC.md:39-41`), and the same in its residue (`:360-362`) |""")
open(p, "w").write(t)
print("ok")
