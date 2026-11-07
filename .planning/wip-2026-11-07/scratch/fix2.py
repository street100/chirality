import sys
p = "/workspace/chirality/docs/arcs/parts/checker-core-CK20.md"
s = open(p).read()
R = [
# Shape A form
("  `conv-struct` compares `m` beside `q` and `s`. The spine rule sets `m` to `q1`",
 "  `conv-struct` and `subtype`'s `v-pi` arm compare `m` beside `q`. The spine rule sets `m` to `q1`"),
# Shape A costs
("  arity: 33 `(t-pi ` sites and 7 `v-pi` sites over 10 files under `lib/` and\n  `prog/`. A new",
 "  arity: 48 lines over 13 files under `lib/` and `prog/`, 41 carrying `(t-pi `\n  and 9 `(v-pi `, measured 2026-11-07 (40 over 10 on 2026-09-30). A new"),
# Shape A forbids
("  Through a seat a type variable opens, the drop passes until §3's second part\n  is closed (§5). ⚑ *This line read without that limit until 2026-11-07,\n  `records/checker-core.md` CK-11.*",
 "  Through a seat a type variable opens, the drop passes until §3's second part\n  is closed (§5). Rule 1 has the same gap: inside a body that binds\n  `(0 A (type 0))`, a capture of a variable of type `A` reads as unrestricted,\n  so the body can drop or return an unmarked closure over a value that is\n  linear at instantiation. Both rules ask `is-linear`, which answers `_ false`\n  for a type variable (`lib/typing/kernel.chiral:335-340`). ⚑ *This line read\n  without that limit until 2026-11-07, `records/checker-core.md` CK-11; the rule 1\n  half was added by the DESIGN audit the same day.*"),
# Shape D
("### Shape D: fold the mark into the seat\n- **Form:** `Seat` grows from two points to four, pure or proc crossed with once\n  or many.\n- **Costs:** the seat is the arrow's effect, and [[records/findings]] FD-62 and\n  `memory-discipline/M9` grow it into an effect row that carries region entries\n  and a row variable. The mark would ride on `E39`'s row and change with it.\n- **Forbids:** keeping this row correct without `M9`. Unwanted.",
 "### Shape D: fold the mark into the seat\n- **Form:** `Seat` is a one-field record over the arrow's effect row since `E39`\n  (`lib/surface/syntax.chiral:12-14`; `VSeat` at `lib/typing/kernel.chiral:39`).\n  It gains `m` as a second field, and rules 1 to 4 read it there. This is A's\n  rule set on another carrier; the two differ in carrier and cost only.\n- **Costs:** 16 lines over 5 files carry `(seat ` or `(vseat `, against A's 48\n  over 13. Every reader of the seat is an effect judgment: `seat-sub` at\n  application (`lib/typing/kernel.chiral:1082`), `row-veq` in `conv-struct`\n  (`:779-781`) and `row-vle` in `subtype` (`:919-921`). Each would carry a field\n  that is no effect, and `is-linear` would read the effect seat to answer a kind\n  question.\n- **Forbids:** what A forbids. Unwanted for the carrier: the seat holds what a\n  call does, and the mark says how often the closure may be held, which is the\n  kind side §5 keeps it on.\n  ⚑ *This shape read \"`Seat` grows from two points to four\" and was refused for\n  tying the row to `M9` until 2026-11-07. `E39` step 2 (`9bb5f96c`) made the seat\n  a record over the row, and `M9` is built as `E258`.*"),
# Shape E cite
("- **Forbids:** the tree's kind-based linearity (`lib/typing/kernel.chiral:321`,",
 "- **Forbids:** the tree's kind-based linearity (`lib/typing/kernel.chiral:330`,"),
# §5 chosen
("  that is sound, D ties the row to `M9`, and E replaces",
 "  that is sound, D puts a kind on the effect seat, and E replaces"),
("  closes the no-closure cases with A or without it, so it takes a roster row of\n  its own homing PRB-127 and the no-closure half of PRB-101. Rule 2's guarantee\n  through a type variable waits on that row.",
 "  closes the no-closure cases with A or without it, so it takes a roster row of\n  its own homing PRB-127 and the no-closure half of PRB-101,\n  `checker-core/CK35` (`docs/arcs/checker-core-arc.md:235`). Rules 1 and 2 both\n  ask `is-linear`, so their guarantee through a type variable waits on that row."),
# rule 4 + scope
("4. **Conversion.** `conv-struct` compares `m` by equality. An unmarked function\n   passes where a marked one is wanted by eta, `(lam (x) (g x))`, which checks\n   against either.",
 "4. **Conversion and subtyping.** `conv-struct` and `subtype`'s `v-pi` arm\n   compare `m` by `qeq` beside `q` (`lib/typing/kernel.chiral:779`, `:918`).\n   `subsume` sends two arrows to `subtype`'s arm and never to `conv-struct`, so a\n   comparison in `conv-struct` alone lets a marked arrow pass where an unmarked\n   one is wanted, and PRB-101's `(twice (mk …))` checks. An unmarked function\n   passes where a marked one is wanted by eta, `(lam (x) (g x))`, which checks\n   against either.\n   ⚑ *This rule named `conv-struct` alone until the DESIGN audit of 2026-11-07;\n   `subtype` gained its `v-pi` arm at `9bb5f96c` (`E39` step 2, 2026-11-06).*\n\n**Scope.** Rules 1 and 2 ask `is-linear`, which answers `_ false` for a type\nvariable (`lib/typing/kernel.chiral:335-340`). Inside a body that binds\n`(0 A (type 0))`, a capture of a variable of type `A` makes no closure linear,\nand a marked closure passed at an ω seat that `A` opens,\n`(drop (=>1 I64 Unit) (cl2 (adopt-fd 5)))`, is dropped. Both close with\n`checker-core/CK35`, and this row's gate asserts neither."),
# soundness M9
("this row adds no seal and does not lean on FD-62. Once `M9` lands, a seal over\nlinear arrows is the composition FD-62 names, and `M9`'s design owes it.",
 "this row adds no seal and does not lean on FD-62. `M9` is built as `E258`\n(`docs/arcs/memory-discipline-arc.md:108`) over arrows that carry no `m`, and\nits design names no linear arrow; a seal over a marked arrow is the composition\nFD-62 names, and it falls to this row's SPEC. ⚑ *This read \"Once `M9` lands …\n`M9`'s design owes it\" until 2026-11-07.*"),
("(`docs/arcs/memory-discipline-arc.md:101`). `M9` closes an escaping closure by\nthe region in its effect (`docs/arcs/memory-discipline-arc.md:102`).",
 "(`docs/arcs/memory-discipline-arc.md:107`). `M9` closes an escaping closure by\nthe region in its effect (`docs/arcs/memory-discipline-arc.md:108`)."),
# Q1, Q2, Q3, Q5, Q6
("| RESOLVED: the kind | `lib/typing/kernel.chiral:321`: \"linearity is a property of the type\"; E159's rule reads `is-linear` (`:360-361`).",
 "| RESOLVED: the kind | `lib/typing/kernel.chiral:330`: \"linearity is a property of the type\"; E159's rule reads `is-linear` (`:370-371`)."),
("(`lib/typing/kernel.chiral:633-637`); a dropped closure",
 "(`lib/typing/kernel.chiral:671-674`); a dropped closure"),
("| RESOLVED: equality, eta as the coercion | the seat and the binder quantity are compared by equality (`lib/surface/syntax.chiral:11`, `lib/typing/kernel.chiral:714-715`) |",
 "| RESOLVED: equality, eta as the coercion | the binder quantity is compared by `qeq` in `conv-struct` and in `subtype`'s `v-pi` arm (`lib/typing/kernel.chiral:779`, `:918`), and `m` is a quantity on the same Pi. The row is compared by inclusion in `subtype` (`:919-921`), so a `qw` below `q1` there is the one-comparison alternative; the tree orders no Pi quantity, and the equality follows `q`. ⚑ *This cell cited the seat's equality until 2026-11-07; `9bb5f96c` made the seat subsume, and `q`'s `qeq` carries the resolution alone* |"),
("`ty-result` walks past every arrow (`lib/typing/kernel.chiral:338`) and stays as it is |",
 "`ty-result` walks past every arrow (`lib/typing/kernel.chiral:348-349`) and stays as it is |"),
("| ⚑ RESCOPED 2026-11-07: it does not, and a row of its own takes it | §3's second part and Shape G; PRB-127 (`records/lenses/problems.md:1781`); the no-closure probes of §2. G's spelling is that row's author call |",
 "| ⚑ RESCOPED 2026-11-07: it does not; `checker-core/CK35` takes it | §3's second part and Shape G; PRB-127 (`records/lenses/problems.md:1781`); the no-closure probes of §2; the roster row at `docs/arcs/checker-core-arc.md:235`. G's default is that row's open call (`records/author-calls.md:756`) |"),
# Ruled 4
("**In plain words.** Rules 3's derivation", "**In plain words.** Rule 3's derivation"),
("`(1 b Backend)` (`lib/surface/parse.chiral:437-441`), and an unnamed binder gets\n`2` (`:441`). A two-item `(1 T)` in a binder list therefore reads as a binder,\nso the numeral-prefix form",
 "`(1 b Backend)` (`try-qbinder`, `lib/surface/parse.chiral:58-80`, which takes\nexactly three items), and any other item gets `2` as an unnamed binder (`:493`).\nA two-item `(1 T)` in a binder list therefore reads as the binder `(ω _ (1 T))`,\nso the numeral-prefix form"),
]
for a,b in R:
    n = s.count(a)
    if n != 1: sys.exit(f"count {n}: {a[:90]}")
    s = s.replace(a,b)
open(p,"w").write(s)
print("ok")
