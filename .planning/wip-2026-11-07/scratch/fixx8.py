import sys
p = "/workspace/chirality/docs/arcs/parts/emitted-speed-X8.md"
s = open(p).read()
R = [
 ("prelude.chiral:36-39", "prelude.chiral:35-38", None),
 ("prelude.chiral:59-74", "prelude.chiral:58-73", None),
 ("`lib/prelude/prelude.chiral:38` | one constructor", "`lib/prelude/prelude.chiral:36-38` | one constructor", 1),
 ("prelude.chiral:44-51`, the `mulhu` arm at `:49`", "prelude.chiral:43-50`, the `mulhu` arm at `:48`", 1),
 ("`lib/prelude/prelude.chiral:74` | one line", "`lib/prelude/prelude.chiral:73` | one line", 1),
 ("prelude.chiral:54-55", "prelude.chiral:53-54", 1),
 ("prelude.chiral:71-72", "prelude.chiral:70-71", None),
 ("erase.chiral:90-107", "erase.chiral:90-108", 1),
 ("erase.chiral:153-157", "erase.chiral:171-175", None),
 ("ir.chiral:21", "ir.chiral:22", None),
 ("ssa.chiral:21-22", "ssa.chiral:22-23", None),
 ("`ck-instrs` types the result `tt-i64` like every other prim\n  (`lib/lowering/tal/check.chiral:225`)",
  "`ck-instrs` types a prim's result from its signature in the prim table\n  (`lib/lowering/tal/check.chiral:241-244`), where `TalTy` offers nothing narrower than `tt-i64`", 1),
 ("mach.chiral:967-1033`, the `mulhu` arm at `:1031`", "mach.chiral:987-1053`, the `mulhu` arm at `:1051`", 1),
 ("mach.chiral:1443-1465`, the `mulhu` keys at `:1456`", "mach.chiral:1463-1485`, the `mulhu` keys at `:1476`", 1),
 ("(`:1427-1441`)", "(`:1447-1461`)", 1),
 ("mach.chiral:1201-1211", "mach.chiral:1221-1231", 1),
 ("emit-core.chiral:379-393", "emit-core.chiral:385-399", 1),
 ("optimize.chiral:60-73", "optimize.chiral:60-72", 1),
 ("compile-back.chiral:247-250", "compile-back.chiral:250-254", 1),
 ("341-342,857-858`", "341-342,877-878`", 1),
 ("mach.chiral:977-982,983-986,1025-1029", "mach.chiral:997-1001,1003-1007,1045-1049", 1),
 ("mach.chiral:1245`) matches", "mach.chiral:1265`) matches", 1),
 ("`peep-hit-rcx` at `:1285`", "`peep-hit-rcx` at `:1305`", 1),
 ("`x64-peep` at `:1321`", "`x64-peep` at `:1341`", 1),
 ("mach.chiral:1245,1285,1321", "mach.chiral:1265,1305,1341", 1),
 ("mach.chiral:977-982", "mach.chiral:997-1001", None),
 ("`(:977-982)`", "`(:997-1001)`", 0),
 ("guard and its masking fallback (`:977-982`)", "guard and its masking fallback (`:997-1001`)", 1),
 ("chacha.chiral:24-25", "chacha.chiral:28-29", None),
 ("with `M32` at `:18`", "with `M32` at `:22`", 1),
 ("chacha.chiral:52-55", "chacha.chiral:76-79", 1),
 ("at literal amounts 16, 12, 8 and 7 (`:52-55`)", "at literal amounts 16, 12, 8 and 7 (`:76-79`)", 1),
 ("chacha.chiral:59-72,76-81", "chacha.chiral:83-95,99-104", 1),
 ("[[arcs/emitted-speed-arc]] `:252-265`", "[[arcs/emitted-speed-arc]] `:289-302`", 1),
 ("[[arcs/emitted-speed-arc]] `:261-265`", "[[arcs/emitted-speed-arc]] `:298-302`", None),
 ("[[arcs/emitted-speed-arc]] `:252-260`", "[[arcs/emitted-speed-arc]] `:289-297`", 1),
 ("catalog.md:505", "catalog.md:510", None),
 ("catalog.md:590-593", "catalog.md:596-599", None),
 ("has no `E115` row, and `:590-593` states", "has no `E115` row, and `:596-599` states", 1),
 ("ledger.md:139,142", "ledger.md:142,145", None),
 ("ledger.md:355", "ledger.md:362", None),
 ("reserved-slot table at `:345-364`", "reserved-slot table at `:352-366`", 1),
 ("[[arcs/crypto-primitives-arc]] `:125`", "[[arcs/crypto-primitives-arc]] `:203`", 1),
 ("ledger-lint.py:2355-2372", "ledger-lint.py:2709-2716", 1),
 ("the sum at `:38-39`, two arms inside `op-name` (`:44-51`), and two extern lines\n  after `:74`.",
  "the sum at `:36-38`, two arms inside `op-name` (`:43-50`), and two extern lines\n  after `:73`.", 1),
 ("`op-parse` chain (`:90-107`)", "`op-parse` chain (`:90-108`)", 1),
 ("`bini-body` (`:967-1033`) on the pattern at `:1025-1029`", "`bini-body` (`:987-1053`) on the pattern at `:1045-1049`", 1),
 ("comment block at `:317-318`", "comment block at `:315-319`", 1),
]
for old, new, n in R:
    c = s.count(old)
    if n == 0:
        continue
    if c == 0 or (n is not None and c != n):
        print("MISS", repr(old[:60]), c); continue
    s = s.replace(old, new); print(c, old[:50])
open(p, "w").write(s)
