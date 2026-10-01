---
node: records-ownership-and-trust
layer: navigation
related: [records/README, arcs/ownership-and-trust-arc, goals/ownership-and-trust, decision-scope, records/homing-triage, records/author-calls, index]
status: current
updated: 2026-10-01
---

# Ownership and trust arc

Every row is a claim [[arcs/ownership-and-trust-arc]] makes, beside what was
measured against it. The prefix is `OT`. [[records/README]] fixes the six fields
and the rule that a row whose `checked:` date predates the last change to the
files it cites is unverified.

### OT-01 nineteen `OT` elements and requirement 3 were owed a roster row

- state:    FIXED
- claim:    `docs/arcs/ownership-and-trust-arc.md` read three rows, `O1` to `O3` (`E53`, `E71`, `E72`), said at `:55` that the other nineteen `OT` elements are owed a row there, and recorded requirement 3 as served by no row, `GAP-08`
- measured: only the arc moves. The `OT` rows of `docs/elements/catalog.md` and `docs/elements/ledger.md` agree at 22, so the nineteen are `E40`, `E43`, `E44`, `E45`, `E46`, `E52`, `E54`, `E55`, `E56`, `E57`, `E58`, `E59`, `E60`, `E61`, `E62`, `E63`, `E73`, `E74`, `E80`; queue row FE8's eleven are a subset. Roster cells over every arc home `E40` (`bridge/C4`, `custody-executes/CU3` to `CU5`) and `E56` (`bridge/C4`). `records/homing-triage.md` sends `E55` and `E73` to `bridge` and `E60` to `native-protocol`, and leaves `E44`, `E52`, `E59`, `E61`, `E62`, `E80` open under question G with no register row. `lib/typing/reflect-floor.chiral`, `lib/typing/kernel-core.chiral` and `lib/lowering/tal/spec.chiral` have zero importers, re-measured 2026-10-01. RESCOPE: rows `O4` to `O11` open for `E43`, `E45`, `E46`, `E54`, `E74`, `E57`, `E58`, `E63`, each naming what is wanted, what stays deferred and its blocking condition, and `O12` opens on `E71` for requirement 3. `O4` to `O11` serve no requirement, and §REQUIREMENTS owes them one
- evidence: .planning/DISPATCH-QUEUE.md:120; docs/elements/catalog.md:170-205, :265, :271, :282-283; docs/elements/ledger.md:138, :236-256; records/homing-triage.md:119-152, :272-282, :408; records/author-calls.md:53, :100, :544; records/lenses/gaps.md:103-115; docs/decisions/decision-scope.md:52-95; docs/definitions/open-edges.md:103-109, :196-211, :235-250; lib/typing/reflect-floor.chiral:53; lib/typing/kernel-core.chiral:54; lib/lowering/tal/spec.chiral:9-12; docs/arcs/bridge-arc.md:54-61, :70; docs/arcs/native-protocol-arc.md:64
- checked:  2026-10-01
- element:  `ownership-and-trust/O4` to `O12`, state `open`, carrying `E43`, `E45`, `E46`, `E54`, `E74`, `E57`, `E58`, `E63` and `E71`. The next stage is `element-design` on `O12`

### OT-02 the goal's conditions 5 to 10 reached no requirement of the arc

- state:    FIXED
- claim:    `docs/arcs/ownership-and-trust-arc.md` stated requirements 1 to 4 only, left `O4` to `O11` serving no requirement, and its header and §What would unblock the build counted three rows
- measured: only the arc moves. The goal amendment `9def6a2` added conditions 5 to 10 to `docs/goals/ownership-and-trust.md:41-98`, and its commit names `O4`, `O5`, `O7` to `O11` as serving one each, `O6` as serving none, and conditions 5 and 7 as reached by no row. Check AG fired on `O4` to `O11`, eight. RESCOPE: requirements 5 to 10 mirror the conditions with their observations; the `req` cells read `O4` 10, `O5` 9, `O7` 6, `O8` 6, `O9` 9, `O10` 9, `O11` 8; `O13` opens for condition 5, blocked at the `bridge/C4` seam where `E56` sits as evidence with no lowering; `O14` opens for condition 7, blocked on `E42`, whose homing is the question-G register row at `records/author-calls.md:566`. Both `open`, `unminted`. `O6` keeps its row with `req` `none ⚑`, its scope the author's call per the goal's honest limits, and check AG reports it alone
- evidence: docs/goals/ownership-and-trust.md:41-98, :127-134; docs/arcs/ownership-and-trust-arc.md:12-14, :46-50, :59, :66-67, :92-114, :116-155, :165-188, :237-239; docs/definitions/secure-datum-model.md:61-71, :135-140, :152-153; docs/definitions/trust-boundary.md:127-129; docs/banks/memory.md:223-226; docs/arcs/custody-executes-arc.md:238-241; docs/arcs/bridge-arc.md:70; docs/elements/catalog.md:172, :198; records/author-calls.md:566
- checked:  2026-10-01
- element:  `ownership-and-trust/O13` and `O14`, state `open`, element `unminted`; `O6`'s scope waits on the author. The next stage is `element-design` on `O12`
