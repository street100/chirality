---
node: decision-closure-family-key
layer: decision
related: [decision-effect-facets, decision-erased-word-level, decision-primitive-with-consumer, decision-inspiration-policy, working-discipline, arcs/parts/enforcement-N25, arcs/parts/memory-discipline-M9, records/author-calls, records/findings]
status: draft
updated: 2026-10-31
---

# Decision: a closure family's key reads no effect, and `E39` moves emitted bytes once to make it so

Derived 2026-10-31 under `.planning/protocol/reconcile.md`, verdict `DISSOLVED`,
for `records/author-calls.md:746`. Its check run, §5, turned that to `NARROWED`: an
unlisted option survives beside (a). §§0-4 stand as the derivation before the check,
the call is the author's, and this note stays `draft`.

## 0. The fork

The compiler groups closures into families by arrow shape, and `$apply` dispatches
on a tag inside the family. The shape includes the crossing bit
(`lib/lowering/upper/closconv.chiral:351`, `:386`). `enforcement/N25` lets a `->`
value sit at a `=>` slot, and a value reaching that slot through a variable keeps
its old family's tag (`docs/arcs/parts/enforcement-N25.md:434-440`). May `E39`
change emitted bytes once to end that, or must the byte gate at
`docs/arcs/parts/enforcement-N25.md:206-207` hold and a `->` value stay refused?

Options: (a) the key drops the bit; (b) keep the bit and refuse, with eta as the
written coercion and a further refusal at `e := {}`; (c) keep the bit and wrap at
the flow; (d) key on the whole row; (e) drop the bit and still demand a coercion;
(f) keep the bit and translate a row-polymorphic def once per projection. Not at
all is out, since `M9` blocks on `E39`.

## 1. What was measured

2026-10-31, on a scratch copy of `bin/`, `lib/` and `prog/` at `212493d0`, with the
blob built by `chirality_blob_file` and the compilers as the build rule writes them
(`docs/definitions/working-discipline.md:27-31`). The roots are every file
`grep -rl '^(def compile-main' lib prog` returns less symlinks: 107, of which 11
refuse on every compiler here. Each compiler compiled the same unmodified blobs, so
a byte difference is that compiler's logic. This run left the suite alone.

| probe | result |
|---|---|
| key dropped against the unmodified compiler | 101 of 107 roots byte-identical. The 6 that move: `prog/compiler.prog`, `paren-audit`, `prose-lint`, `shape-census`, `test-runner`, `wield` |
| its fixpoint | `C1` differs from `C2` at char 3040, `C2 == C3`, size unchanged at 1,544,568 B |
| `$apply`'s effect flags under the dropped key, four ways: one member as today, all pure, all crossing, the bit join | byte-identical on 107 of 107 roots, and on the probes below |
| control: the same chain's codomain mutated | 52 of 107 roots move, so the comparison sees a field that has a reader |
| FLAG 2's fixture, `seat=` dropped as the stand-in | 162 on the unmodified key, 122 dropped, under all four annotations. Right answer 122 |
| a family holding a real `exit` crossing and a pure member, both orders, `seat=` dropped | 141, right, under all four annotations |
| a `->` arrow nested in a ground codomain, `(-> I64 (List (-> I64 I64)))` at `(=> I64 (List (=> I64 I64)))`, `seat=` dropped | 81 with the two reads dropped, where 40 is right: `core-eq` still reads `e` (`closconv.chiral:218-221`). 40 once that read goes, with 0 of 107 roots moving against the two-read drop |

The last row's stand-in admits more than `E39` will, since `conv` keeps row
equality under a data parameter. The route that stays real is by reading: two
`conv`-equal rows spelled in different orders
(`docs/arcs/parts/enforcement-N25.md:172-180`) are unequal to a structural
`core-eq`.

By reading, the effect field has these readers: `pi-effs` at the two key sites and
at `apply-ty`'s call (`lib/lowering/upper/closconv-driver.chiral:209`),
`prim-is-port` over extern types (`lib/module/sig-derive.chiral:33`), and carriers
that copy it (`lib/module/loader.chiral:39`,
`lib/lowering/upper/closconv-driver.chiral:48`, `:251`). The peel ignores the seat
(`lib/lowering/compile-front.chiral:99`, `:123`, `:200`, `:203`, `:207`) and nothing
re-checks `closconv-sig`'s output (`:494`).

## 2. Eliminations

| option | what removed it |
|---|---|
| (b) | **The published reason does not transfer.** Effekt refuses because each effect is a block parameter and a pure function has the wrong arity (`records/findings.md:4693`). Here a quantity-0 binder is dropped at `lib/lowering/compile-front.chiral:200` and a family with a mixed bit ran the right member under all four annotations, §1, so the bit changes no arity and no calling convention. Effekt's own capture sets, absent at run time, subsume (`:4693`), which is the rule this tree's bit would follow. Flix's refusal of a variable flow sits on a dropped key (`:4689`), so it is (e). **The principle.** FLAG 2's second clause is the one with no precedent: at `e := {}` a further refusal (`docs/arcs/parts/enforcement-N25.md:466`). A row-polymorphic higher-order def carries a bare `e` on its own arrow, so a pure caller has no `e` to pick: `{}` is refused, and any other value makes the def crossing and `seat-sub` refuses the call (`lib/typing/kernel.chiral:571`). That breaks `PRINCIPLES.md:62`, the empty signature as the composable base case, at exactly the empty signature, and the variable's stated purpose (`docs/decisions/decision-effect-facets.md:116`). `PRINCIPLES.md:140`'s limit gives no shelter, because it covers a check that cannot see safety and `{} ⊆ r` is decided (`docs/arcs/parts/enforcement-N25.md:174-178`). The one written reason is N25's own byte gate, and §1 prices it at six compiler-carrying roots with `docs/definitions/working-discipline.md:36-41` admitting the move. `docs/arcs/parts/checker-core-CK20.md:209`'s eta precedent reaches the first clause alone: a mark has no variable |
| (c) | A wrap needs a flow. `LEIJEN16` §5.3 records the two places it fails, instantiation at the empty effect and a function hidden in data (`records/findings.md:4687`), which are this row's two objections. Its published form elaborates a row with run-time meaning, `EVIDENTLY20:725-726`, and this tree's row has none. The elaboration is the kernel-to-lowering channel at `docs/arcs/parts/enforcement-N25.md:467-469`. MLton's retag needs flow-derived sets from monomorphisation, and it merges under containers (`records/findings.md:4691`) |
| (d) | A `{a}` value at `{a,b}` takes the same wrong tag. `POLYDEFUNCX:170-175` and `LEIJEN16`'s `map` are one failure from two sides (`records/findings.md:4699`) |
| (e) | Flix is a published instance by reading, a typer policy with no representation behind it, no stated reason and no pinned test (`records/findings.md:4689`), so it hands over nothing to transfer. Once the key reads no effect, the refusal guards no hazard from this bit, and `PRINCIPLES.md:127` leaves it as a tax on safe code with no written reason |
| (f) | `LEIJEN16:1178`'s two translations exist because the row changed the calling convention, `LEIJEN16:1110-1112`, a reason absent here (`records/findings.md:4687`). It needs monomorphisation over an erased binder, which this tree lacks (`:4701`), leaves a `->` at `=>` under eta, and moves more bytes than (a) to protect a bit with no reader |

## 3. The surviving option, (a)

The family key reads shape and no effect, at three reads:
`lib/lowering/upper/closconv.chiral:351`, `:386`, and the `e` comparison in
`core-eq` at `:218-221`. Flix is its published form on the key (`records/findings.md:4696`),
with the tag kept, since this tree has no indirect call (`:4701`). The row binder
adds a fourth, by reading: `free-indices` (`closconv.chiral:72`) reads no row today,
and N25's walkers must keep it so, or a nested row variable turns a ground codomain
into a variable one.

**The join clause is struck.** Reconcile's first run at this call wrote that
`$apply`'s annotation carries its members' join. Nothing rests on it: §1 measures
all pure and all crossing at the same bytes. As a row the join is ill-formed, since
a member's entry names a binder `$apply` does not have, such as a region's `s` at
`docs/arcs/parts/memory-discipline-M9.md:153`, and at most it is the projected bit.
A bit join took 18 lines in the scratch patch and has no consumer
(`docs/decisions/decision-primitive-with-consumer.md`), and no gate can fail on it,
since its mutants emit the same bytes (`PRINCIPLES.md:256`). It also fails to give a
later re-check what it would want: a pure caller of a mixed family reads crossing
under a join too, and purity then has to come from the call site, which is the form
Flix publishes (`records/findings.md:4689`).

**What (a) requires of the field is one constraint.** A dispatcher never states pure
over a crossing member. Reading one member, as the code does today, breaks it on a
mixed family, and `mk-pi` pads a short list with pure
(`closconv.chiral:1163-1164`), so both fail open. `closconv.chiral:1180` already
calls an unread wrong annotation wrong. A bit join and a constant crossing both meet
it at the same bytes, so the field divides no option here. This call has one
survivor, and the spelling goes to `design-to-spec`.

**Order.** It lands as the first promotion of `E39`'s build, after `E39`'s mint.
Today's programs have no hazard, since `seat=` still refuses
(`lib/typing/kernel.chiral:724`), so nothing needs it sooner, and its consumer is
N25's `subtype` arm. After it, the remaining commits meet the byte gate against the
promoted compiler on the same source.

## 4. What it leaves open

- **`records/author-calls.md:745` and `:747` stay open and this note answers neither.**
  The three reads consult no row, so neither outcome changes the drop. `:745` still
  blocks `E39`'s mint, so this row removes one blocker of two, and the drop waits with
  it. The field's constraint is stated on the projected bit for that reason: what a
  bare `=>` on a dispatcher covers past the bit is `:745`'s question, and nothing reads it.
- **The spelling of `$apply`'s effect field,** for `design-to-spec`. A session's
  reading, no ruling: constant crossing, since it removes closconv's last read of the
  effect and needs no line beyond the constant. A bit join keeps an all-pure dispatcher
  stating pure. Retiring the spelling altogether is the note at `closconv.chiral:1180-1182`.
- **Trigger.** A row entry gaining a run-time form, such as a handler's evidence under
  `E26`, reopens (c) and (b) for that entry (`records/findings.md:4698`). A reader of a
  dispatcher's effect reopens the field.
- **Owed by the design, outside this note.** `docs/arcs/parts/enforcement-N25.md:203-207`
  and the catalog row's last clause state the byte gate this note moves.
- **The key stays unsound on a row-free route, measured, and this drop does not reach it.**
  On the unmodified compiler, with `inc`, and `other` tripling:
  `(def app (-> (0 B (type 0)) (-> I64 B) I64 B) (lam (B f x) (f x)))` and
  `(def via-var (-> (-> I64 I64) I64) (lam (f) (app I64 f 41)))`, then
  `(+ (via-var inc) (app I64 other 1))` exits 126 where 45 is right. A closure with a
  ground-codomain tag reaches a variable-codomain family (`closconv.chiral:366-377`), and
  `via-var inc` runs `other`, with no refusal. No row is involved. A grep of `records/`,
  `docs/arcs/` and `docs/banks/` found no row for this flow. It needs a home.
- **A source question.** `docs/decisions/decision-inspiration-policy.md:65` lists Koka's
  runtimes as source-avoided for `E39`, and FD-144 pins `KOKAHND`, `KOKAKKLIBH` and three
  compiler files. This verdict leans on `LEIJEN16` and `EVIDENTLY20` for Koka. Whether
  those pins stand is its own call.

**Limits.** Every source reading is FD-144's, with its gaps at
`records/findings.md:4703`: nothing was compiled and no system has both rows and
tag-dispatched families. `lib/` and `prog/` write no row today, so (b)'s cost in §2 falls
on code not yet written, and `M9` avoids it on purpose
(`docs/arcs/parts/memory-discipline-M9.md:355`). That is this elimination's weakest
point. The `seat=` stand-in admits more than `E39`'s `subtype` arm will.

## 5. The check, 2026-10-31: `NARROWED`

Run under `.planning/protocol/reconcile.md:146-151`, on a scratch copy of `bin/`, `lib/` and
`prog/` at `bfdac7d0`, whose rebuilt compiler is byte-identical to `bin/chirality-bin`. The
suite and `tools/test/apply-word.sh` were not run. Four compilers:

| name | change |
|---|---|
| base | none |
| (a) | the three reads of §3 |
| (g), unlisted | `arrow-key-eq` (`lib/lowering/upper/closconv.chiral:382-386`) compares domain counts alone, and `apply-ty` (`:1183-1185`) states its codomain as the erased word, spelled `(c-var 0)` for `lib/lowering/compile-front.chiral:98`. A word scrutinee recovers its data from its first arm (`lib/lowering/upper/lower.chiral:183-191`) |
| (r), unlisted | `fv-site` (`closconv.chiral:899`) poisons the slot's family when a variable's own key differs from the slot's |

Every fixture uses `inc`, `other` and `app` from §4, and the right answer is the first number.

| route | right | base | (a) | (g) | (r) |
|---|---|---|---|---|---|
| `PRB-124`: `(app I64 f 41)` over a parameter | 45 | 126 | 126 | 45 | refused |
| the same over a variable bound from `(box f)` | 45 | 126 | 126 | 45 | refused |
| hidden: `(cons h r)` from `(List (-> I64 I64))`, then `(app I64 h 41)` | 45 | 126 | 126 | 45 | 126 |
| hidden: `(pair f x)` from `(Pair (-> I64 B) I64)` | 45 | 126 | 126 | 45 | 126 |
| a domain: `(-> (-> I64 I64) I64)` through `(-> A I64)` | 45 | 4 | 4 | refused | refused |
| a return: `(-> I64 I64)` through `(-> I64 B)` and out to a ground slot | 165 | 123 | 123 | refused | refused |
| FLAG 2 by variable and by field, `seat=` dropped | 122 | 162 | 122 | 122 | unbuilt |
| curried: `(-> I64 I64 I64)` through `(-> I64 B)` at `B := (-> I64 I64)` | 66 | 21 | 21 | 62 | refused |
| curried and hidden in a `List` | 66 | 21 | 21 | 62 | 21 |
| curried, with the ground family holding no member of its own | 56 | refused | refused | 15 | refused |

| cost | (a) | (g) | (r) |
|---|---|---|---|
| roots moved of 107, against base | 6 | 53 | 0 |
| new refusals among the 107 | 0 | 0 | 0 |
| fixpoint | `C2 == C3`, 1,544,568 B | `C2 == C3`, 1,548,664 B | `C1 == C2 == C3`, 1,548,664 B |
| image bytes over the 96 roots that compile | -4,096 | +249,856, 0.82% | 0 |
| 145 sample and test roots, compiled and the 110 that compile on base run, exit and stdout | unchanged | `e170_qtt_semiring` newly refuses, the rest unchanged | unchanged |

`e170` refuses at `$apply2 <- mach-gbnw`, `body is not a lambda chain`: the merged family reaches
a member the old family left unreached, and the refusal is family-wide (`closconv.chiral:716`).
(r)'s zero says no tracked root reaches a visible flow, which answers the count
`records/lenses/problems.md:1750` left open, for that form of the flow.

**The option set was wrong.** (g) answers FLAG 2 and `PRB-124` with one repair. It contains (a),
since all three reads go, and it removes §3's fourth read, since `cod-key-eq` and with it
`free-indices` no longer decide a family. The reason `closconv.chiral:360-365` gives for a
concrete codomain holds for a member's concrete type: erasing the key alone leaves `C2` refusing
`m-lookup` with `branch not a ctor`. It stops holding once the return is stated as the word, a
statement that moves 0 of 107 roots by itself, so the merge carries all 53. A global function id
was not built. By reading, a tag from a family with no arm for it faults at run time, which meets
neither half of the claim at `records/lenses/problems.md:1749`, and merging the arms to give it
one is (g).

**The title and §3's order hold for (a) alone.** Under (g) the repair has a consumer today in
`PRB-124`, so it lands as its own lowering promotion with no wait on `E39`'s mint. `E39` then moves
no bytes and `docs/arcs/parts/enforcement-N25.md:206-207` stands as written. "Today's programs have
no hazard" at §3 is true of the bit and false of the family key. (a) followed by (g) moves bytes
twice.

**(r) is out as the repair.** It misses both hidden rows, where a field's type reaches `closconv`
as a variable. It stays available beside (g) for the curried rows it refuses.

**(b) stays out, on other grounds than §2's.**

- `PRINCIPLES.md:62` is a sentence about the weight of a type, and a pure def composing with a pure
  def survives (b). It reaches FLAG 2's second clause alone. That clause is avoidable: read the bit
  off the written head and leave `e := {}` admitted, and a literal or global at the slot still keys
  by the declared domain (`closconv.chiral:899`). A pure caller then has `{}` to pick, so §2's
  dilemma is not forced. An absent Effekt reason removes a precedent and leaves the option standing.
- What removes it: its coercion does not lower. `(hof (lam (x) (f x)))` over a parameter `f` refuses
  on all four compilers with `lambda stays upper`, because `captys-ok` refuses an arrow capture
  (`closconv.chiral:737-742`). So "eta as the written coercion" fails at the variable flow, the one
  flow the refusal exists for, and `docs/arcs/parts/checker-core-CK20.md:209` does not supply it.
- Its one written reason is the bytes, which hold only while `PRB-124` stays open or takes (r)'s
  partial repair. It also refuses the case `PRINCIPLES.md:55` states, a function as a process with
  no effects, and the head-read form adds a distinction between `->` and `=> (row)` that only the
  lowering key reads.

**(c) stays out, and §2's channel objection is half wrong.** (r) reads both keys at the spine with
no kernel channel, so `docs/arcs/parts/enforcement-N25.md:467-469` overstates what `subsume` alone
sees. The wrap falls on the measured hidden rows and on the same `captys-ok` refusal. (d), (e) and
(f) are unchanged.

**The join's strike holds, with a stronger control.** §1's control mutates the codomain, so it
shows the comparison sees the chain and leaves the effect field unvaried. A planted reader of the
field, turning the codomain to `Bool` when any flag is set, moves 0 of 107 roots under all pure, 6
under one member and 16 under all crossing, against (a). The four-way test can fail, and it fails
on a reader. Unplanted, all pure and all crossing again move 0.

**The source question moves nothing.** No Koka source pin carries a line of §§0-4 beyond the bullet
that names them, and every row of this section is behaviour measured here. Flix, Effekt and MLton
pins stay in §2, and `records/author-calls.md:744` and `:748` hold whether they stand.

**`records/author-calls.md:745` does not decide the order.** No read of (a) or (g) consults a row,
so neither outcome changes either repair. Its being open holds (a) only through §3's choice to land
after the mint, and it holds (g) not at all.

**Survivors: (a) and (g).** The call is the author's. **Limits.** (g)'s suite run, its `e170`
refusal and the `apply-word` rows that read the codomain (`closconv.chiral:1176`) are unexamined,
and word returns give `ck-prog` less to check (`lib/lowering/tal/check.chiral:65-70`). The curried
rows stay wrong under every option, and the curried-and-hidden row has no measured repair.
