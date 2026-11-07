import sys
p = "/workspace/chirality/docs/arcs/parts/checker-core-CK20.md"
s = open(p).read()
R = [
("| the data-field twin of the same rule, on the same `is-linear` | `lib/module/loader.chiral:495-496` |",
 "| the data-field twin of the same rule, on the same `is-linear` | `linear-bad?`, `lib/module/loader.chiral:556-557` |"),
("| the Pi carries a binder quantity and a one-bit seat, and nothing for its closure | `lib/surface/syntax.chiral:21`, `lib/typing/kernel.chiral:26` | IMPLEMENTED | every arrow |",
 "| the Pi carries a binder quantity and a seat, and nothing for its closure; the seat is a one-field record over the arrow's effect row since `E39` | `t-pi` at `lib/surface/syntax.chiral:25`, `Seat` at `:12-14`; `v-pi` at `lib/typing/kernel.chiral:27`, `VSeat` at `:39` | IMPLEMENTED | every arrow |"),
("| the seat is compared by equality, and so is the binder quantity | `lib/surface/syntax.chiral:11`, `conv-struct` at `lib/typing/kernel.chiral:708-716` | IMPLEMENTED | `conv` |\n| `subtype` has no arm for `v-pi`; an arrow falls through to `conv` | `lib/typing/kernel.chiral:799-810` | IMPLEMENTED | `subsume` |",
 "| conversion compares the binder quantity by `qeq` and the rows by mutual inclusion | `conv-struct`, `lib/typing/kernel.chiral:773-786`, `qeq` at `:779` | IMPLEMENTED | `conv` |\n| `subtype` has a `v-pi` arm: the binder quantity by `qeq`, the row by inclusion, the domain contravariant and the codomain covariant, so a `->` value passes where a `=>` is wanted. Two arrows never reach `conv-struct` from `subsume` | `lib/typing/kernel.chiral:906-930`, the arm at `:916-927`, `qeq` at `:918`; added by `9bb5f96c` (`E39` step 2, 2026-11-06) | IMPLEMENTED | `subsume` |"),
("| lam introduction audits its own binder and returns the captured usage once | `check-body`, `lib/typing/kernel.chiral:945-951`, through `strip-binder` at `:633-637` |",
 "| lam introduction audits its own binder and returns the captured usage once | `check-body`'s `t-lam` arm, `lib/typing/kernel.chiral:1138-1144`, through `strip-binder` at `:671-674` |"),
("| the surface arrow: a head of `->` or `=>` and a list of binders `(q name ty)` | `lib/surface/parse.chiral:182-183`, `:417-441` |",
 "| the surface arrow: a head of `->` or `=>`, an optional leading row item on `=>`, and a list of binders `(q name ty)` | `lib/surface/parse.chiral:183-184`, `parse-arrow` at `:433-453`, `parse-binder` at `:489-493` |"),
]
for a,b in R:
    n = s.count(a)
    if n != 1: sys.exit(f"count {n}: {a[:80]}")
    s = s.replace(a,b)
open(p,"w").write(s)
print("ok")
