---
row: lowering-and-emit/LE74
arc: lowering-and-emit
title: the dead skip site and the stale skip comment: st-pois-defunc and the CState field only it wrote are deleted, and the comments that name collect as the cause's source are corrected
kind: law
origin: new
req: 1, 4
status: draft
updated: 2026-11-19
---

# lowering-and-emit/LE74: the dead skip site and the stale skip comment

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

Measured at HEAD `9e5f9aec`, 2026-11-19. `git diff 959010ab HEAD -- lib
prog/compiler.prog bin` is empty and `git status` shows no `lib/` change, so
every `lib/` line below reads the same at both. The roster row's scaffold was
not run (`pack.py --start` writes the arc file, which the orchestrating session
holds); the bundle was read without it. Three builds ran under
`tools/contain/contain.sh` from `git archive HEAD lib prog` copies in the
session scratchpad, peak 628 MB. Their results are in §2.

## 1. The obligation

- **The row:** no def in the compiler is unreachable from every caller while a
  refusal profile counts it as a live site, and no comment over the skip channel
  names a cause the code does not build. `st-pois-defunc` goes, with whatever
  only it kept alive, and the comments that describe it or its `why`s are
  brought to the code.
- **Serves:** requirement 1 of [[arcs/lowering-and-emit-arc]], through `E367`:
  the deletion takes a site that no root can reach out of the obligations
  `E367`'s profile must carry (`E367-lowerings-refusal-profile-SPEC.md:303`,
  reason *"no caller since `E256` retired it"*). The comment half serves
  requirement 4, "Every state claim over one of this arc's elements names code
  that says what the claim says". The roster's `req` cell reads `1` alone.
- **Goal:** [[goals/self-hosting]], conditions 4 and 5, as the arc header states.
- **Origin:** `LE70`'s residue items 1 and 3
  (`docs/arcs/parts/lowering-and-emit-LE70.md:287-295`). Item 3 named `LE7` as
  the comment's home; the roster row moved it here.

## 2. What the tree holds

- **Bank:** [[banks/erasure]] Shard E (`docs/banks/erasure.md:82`): closures are
  one program-wide `$clo` sum, built by `closconv-driver.chiral`, `E256`. The
  skip channel itself has no bank shard; it is `E97`'s and `E187`'s, rostered at
  `LE7` and in the enforcement arc. Nothing here is a new concept, so no bank is
  owed.

| what exists | where | rung | reached by |
|---|---|---|---|
| `st-pois-defunc`, the poison-and-record helper, with its 4-line comment | `lib/lowering/upper/closconv.chiral:643-653` | dead | nothing. The token occurs in `lib/`, `prog/` and `tools/` at `:647` (the def) and `:579` (a comment) only; no string literal spells it, so no gate or judge reaches it by name. `E256` retired its caller, E188's guard (`tools/test/defunc-blame.sh:15-20`) |
| `CState`'s fourth field `dsk`, the list `st-pois-defunc` appended to | `closconv.chiral:581`; passed through unchanged by the four `st-*` helpers (`:630-641`); started at `nil` (`:905`) | dead | read once, at `closconv-driver.chiral:320`, and handed to `ccout` (`:324`) and `u-dsk` (`:331`). With its only writer uncalled it is `nil` on every program |
| the `CState` comment naming `st-pois-defunc` and a `:851` call site | `closconv.chiral:574-580` | stale | the third `st-add-pois` caller is at `:798` |
| the import of `skip-diag`, commented *"SkRec / sk-defunc -- the cause the guard states"* | `closconv.chiral:26` | stale | without `st-pois-defunc` and `dsk`, `closconv.chiral` names no `skip-diag` symbol; the driver uses `mk-skrec` and `sk-defunc` (`closconv-driver.chiral:208`) and imports `skip-diag` only through `closconv` (`:23-25`) |
| the live channel: `u-dsk-fam` files one `sk-defunc` per refused `cs-g` site | `closconv-driver.chiral:200-210` | IMPLEMENTED | `closconv-sig-x` (`:331`); gated by Phase 27 (`tools/test/run-tests.sh:372`, `defunc-blame.sh`, mutants M1 to M3 on the driver's text, `:325-341`) and Phase 57 (`closure-dispatch.sh` M7) |
| the live `why`s | `u-site-why`, `closconv-driver.chiral:190-193`: `"lambda chain shorter than its type"` (`:192`) or `ex-site`'s relay of the previous round's cause for one of the site's constructors (`:193`, causes built at `lib/lowering/compile-back.chiral:399`, `:403`, `:430-431`) | IMPLEMENTED | as above |
| `SkReason`'s comment over `sk-defunc` | `lib/lowering/skip-diag.chiral:11-14`: refused *"at `collect` (E188)"*, `why` *"one of two discriminants, "no declared type" or "family arity disagrees with the global's""* | stale | neither literal occurs in `lib/`; the second survives only as Phase 27's pre-change baseline (`defunc-blame.sh:148`) |
| two more comments placing the cause in `collect` | `closconv-driver.chiral:145-147` (*"`dsk` is what `collect` stated"*) and `:312-313` (*"Synthesis's causes join collect's in `dsk`"*) | stale since `E256` | `CCOut`'s `dsk` holds `u-dsk`'s records alone |
| `FR`'s comment, *"a poisoned family"* | `lib/lowering/compile-front.chiral:453-456` | stale since `E256` | the record is a site left out of the one sum |
| `E367`'s profile over the site | `docs/elements/specs/E367-lowerings-refusal-profile-SPEC.md:89` (six sites), `:91`, `:152-153`, `:299-310` | DESIGNED (SPEC audited, unbuilt) | carries `(rsk-eo lowering.upper.closconv.st-pois-defunc.sk-defunc.1 … lowering-and-emit/LE74)` and `(rsk-eo skip.attr.sk-defunc … enforcement/N4)`; `:91` already reads the LE74-first case: five sites, `sk-defunc` one, `attr.sk-defunc` not owed, both entries absent |
| the census's stale rule | `docs/elements/specs/E210-gate-census-SPEC.md:103` | DESIGNED | an entry whose key is absent from the obligations blocks as stale under L7 |
| `E315`'s plan over `CState` | `docs/elements/specs/E315-def-refused-unlowerable-SPEC.md:256-257`: `CState` gains three fields, *"the nine `cstate` sites in the file and `closconv-driver.chiral:320` follow"* | DESIGNED (SPEC audited, unbuilt) | three of the nine are `st-pois-defunc`'s (`:649`, `:652`, `:653`) |

### What the deletion moves, measured

Three compilers built from scratch copies: `base` (HEAD), `A` (the def and its
comment deleted) and `B` (A, plus `dsk` dropped from `CState`, its seven sites
edited, the `skip-diag` import moved to the driver). Each built by
`bin/chirality-bin` and then by itself.

| measure | base | A | B |
|---|---|---|---|
| `C1` bytes | 2,183,551, `cmp`-equal to the committed `bin/chirality-bin` | 2,179,455 | 2,179,455 |
| `C1 == C2` | yes | yes | yes |
| `C1` against base | | differs at byte 98 | differs from A |

The file shrinks by 4,096 B in both, so the layout pads to a page and A and B
differ only inside it. A fourth copy, B with the new `skip-diag.chiral:11-15`
comment, built `cmp`-equal to B: a comment moves no byte.

Emitted programs, each compiled by base, A and B:

| root | imports the closure pass | result |
|---|---|---|
| `tools/test/samples/e100_poly_ho.prog`, `e147_nested_ho.prog` | no; each uses closures, so the pass runs on it | identical bytes and stderr, 82,303 and 78,207 B |
| `prog/samples/e108_shift.prog`, `e123_porttype_carrier.prog`, `prog/resolve.prog` | no | identical bytes |
| `tools/test/samples/e256_short_chain.prog` (Phase 27's breaker) | no | refused in all three, stderr byte-identical: the cause clause still names `pick` |
| `prog/prose-lint.prog` | yes, through `lowering/compile-all` | 2,224,511 to 2,220,415 B, differs; stderr identical |

So the deletion moves the compiler's own image and the image of any root whose
blob carries `closconv`, because the back half emits every def that lowers
(arc requirement 7's sixth limb, `lib/lowering/compile-back.chiral:213-219`). The
roots that carry it at HEAD are `prog/compiler.prog`, `prose-lint.prog`,
`paren-audit.prog`, `shape-census.prog`, `tail-area-census.prog`, `wield.prog`,
`e265-self-heap.prog`, `gate-entry-type.chiral` and `gate-registration.chiral`
(a grep for imports of `lowering/compile-all` or `lowering/upper/closconv`). A
program that does not import the compiler emits the same bytes.

### Prior art

The fork is whether a cleanup that deletes a dead writer also deletes the state
it alone wrote. rustc's `dead_code` lint reports a struct field that is never
read; this field is the converse, read and never written past its initial
value, which no lint the session knows of reports. No `FD` row pins either
point: a grep of `records/findings.md` for `dead_code`, `never read`, `U1000`
and `Wunused` returns nothing. Owed research, unpinned; no conclusion below
leans on it.

## 3. The delta

- `st-pois-defunc` and its comment, 12 lines, still in the tree.
- `CState.dsk`, a field with no writer, still threaded through four helpers and
  the driver.
- Five comments that place the cause in `collect` or name the deleted def:
  `skip-diag.chiral:11-14`, `closconv.chiral:26` and `:574-580`,
  `closconv-driver.chiral:145-147` and `:312-313`, and `compile-front.chiral:453-456`'s
  *"poisoned family"*.
- Nothing is missing from the live channel: `u-dsk-fam` files every cause, and
  Phases 27 and 57 gate it.

**Verdict:** a delta. Deletion and comment correction, no new behavior.

## 4. The shapes

### Shape A: the def alone
- **Form:** delete `closconv.chiral:643-653`; rewrite `skip-diag.chiral:11-14`;
  rewrite `:574-580` to say `dsk` has no writer in `collect`.
- **Costs:** 12 lines out, two comments. Measured above.
- **Forbids:** nothing new. It leaves `CState` carrying a field that is `nil` on
  every program, read once, and named by a comment that must explain why it is
  there. The dead channel moves up one level and stays.

### Shape B: the def and the state only it wrote
- **Form:** A, plus `CState` loses `dsk` (`:581`); the four helpers (`:632`,
  `:635`, `:638`, `:641`) and the start state (`:905`) drop the fourth slot;
  `closconv-sig-x` destructures three fields (`closconv-driver.chiral:320`) and
  passes `nil` where it passed `dsk` (`:324`, `:331`); the `CState` comment's
  `dsk` paragraph (`:574-580`) goes with the field; the `skip-diag` import
  moves from `closconv.chiral:26` to the driver, the one file that names its
  symbols; the five comments of §3 are corrected.
- **Costs:** about 30 lines touched in four `lib/` files, all in the closure.
  Measured above: the fixpoint holds, and the emitted programs and Phase 27's
  breaker are byte-identical to A's. No gate needle or probe names `cstate`,
  the `dsk` slot, `(ccout s nil dsk)` or the import line (a grep over `tools/`,
  `prog/` and `lib/` outside the two files returns nothing). `CCOut`'s and
  `FR`'s `dsk` fields stay: `u-dsk` writes them.
- **Forbids:** a cause filed during `collect` without restoring a field. No
  live code files one, and `E315`, which adds collect-time records, adds its
  own `dcl` field (`E315-def-refused-unlowerable-SPEC.md:256`) rather than
  reusing `dsk`.

### Shape C: give `st-pois-defunc` a caller
- Rejected in a line: `E256` made the condition the old guard refused
  unreachable, since a function-value global keys by its own type
  (`defunc-blame.sh:16-20`). There is nothing for a caller to report.

## 5. The call

- **Chosen:** Shape B. The field exists only to carry what `st-pois-defunc`
  appends, and every rule and structure in this tree is held to earning its
  keep or being cut (`PRINCIPLES.md:223-224`). Shape A keeps a field whose one
  function is gone and spends a comment explaining that. B's extra lines are
  measured to move no emitted program and no refusal.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Does the deletion move emitted bytes, or only the compiler's image? | RESOLVED, measured | the compiler's image and the image of a root whose blob carries `closconv` (nine roots at HEAD, §2); every other program byte-identical. The row's *"moves the binary"* holds for `bin/chirality-bin` |
| 2 | Is there really no caller? | RESOLVED, measured | §2 row 1: two occurrences, both in `closconv.chiral`, neither a call or a string |
| 3 | Delete `dsk` with the def? | RESOLVED | `PRINCIPLES.md:223-224`; Shape B |
| 4 | Which comments does "the stale skip comment" cover? | RESOLVED | every comment that names the deleted def or places the cause in `collect`: the five of §3. Each is false at HEAD or becomes false at the deletion |
| 5 | LE74 before or after `E367`? | RESOLVED: **before** | see below |
| 6 | Order against `E315`? | RESOLVED: either; whichever lands second re-takes | both edit `CState`'s field list and its `cstate` sites. `E315`'s step 0 re-takes on HEAD; its count reads six sites and a three-field record if LE74 is first. Residue item 5 |

**The order against `E367`: before.**

- *LE74 first.* `E367`'s step 0 finds five sites and `sk-defunc` on one, as its
  SPEC already anticipates (`E367-…-SPEC.md:91`, `:153`). Its step 1 writes
  three residue entries where it lists five (`:299-310`): the two `rsk-eo`
  lines for `lowering.upper.closconv.st-pois-defunc.sk-defunc.1` and
  `skip.attr.sk-defunc` are not written, because the first key has no site and
  the second is owed only for an arm with two or more sites
  (`E210-gate-census-SPEC.md:290`). `rsk-owners` keeps `sk-defunc` under
  `enforcement/N4`: the `u-dsk-fam` site is fixtured as `S2`. LE74 touches no
  census file and runs no census phase.
- *LE74 after.* Its commit must also delete those two `rsk-eo` lines from
  `tools/test/census/refusal-skip.chiral`, or Phase 161's L7 reads both stale
  (`E210-…-SPEC.md:103`) and goes red. A lowering build then edits `E367`'s
  residue module and must run Phase 161 beside the BUILD RULE.
- `E367` waits on `E210` and `E361`, both unbuilt, and on three earlier
  promotions; LE74 waits on nothing. Before is ready sooner and has fewer files.
  It still holds one slot in the serial promotion order, and a build on an older
  base re-runs on HEAD before it lands.

## 6. The mint packet

- **Elements:** one. The deletion, the field and the comments are one
  correction to one channel and land in one commit.
- **Pipeline:** `direct`. §5 settles the shape and §4's Shape B lists every
  edit; no SPEC.
- **Band:** `UNASSIGNED`. The arc holds no reserved block
  (`docs/arcs/lowering-and-emit-arc.md` header, "reserved element block:
  **none**").
- **Catalog row:**
  `| E<NN> | **The dead skip site leaves the closure pass**: st-pois-defunc, uncalled since E256 retired E188's guard, is deleted from lib/lowering/upper/closconv.chiral with CState's dsk field, which only it wrote; closconv-sig-x passes nil where it passed collect's always-empty list, the skip-diag import moves to closconv-driver, the one file naming its symbols, and the comments that placed the sk-defunc cause in collect (skip-diag.chiral's SkReason note, closconv's CState and import notes, CCOut's and closconv-sig-x's notes, FR's "poisoned family") name u-dsk-fam and u-site-why's two causes; no emitted program moves, the compiler's image does | law | none | none | regularity: a structure that does not earn its keep is cut (PRINCIPLES.md:223-224); requirement 1 through E367's site census, requirement 4 for the comments. Designed by lowering-and-emit/LE74 | SH |`
- **Ledger row:**
  `| E<NN> | lowering | design | The dead skip site deleted: st-pois-defunc and CState's dsk out of closconv.chiral, the driver's three dsk uses passing nil, the skip-diag import moved to the driver, five comments corrected. Check: st-pois-defunc and a four-field cstate occur nowhere in lib, prog or tools; the BUILD RULE at C1 == C2; e100_poly_ho, e147_nested_ho, e108_shift, e123_porttype_carrier and resolve.prog emit bytes cmp-equal to the pre-change compiler's; e256_short_chain's refusal stderr byte-identical; Phases 27 and 57 green; if E367 has landed, refusal-skip.chiral's two LE74 and attr.sk-defunc entries removed and Phase 161 green. | lowering-and-emit/LE74, E256, E187, E367 | SH |`
- **Size:** four `lib/` files, all inside the compiler closure. `closconv.chiral`
  about 25 lines out and 6 changed; `closconv-driver.chiral` 1 line in, 3
  changed, two comments rewritten; `skip-diag.chiral` a 4-line comment
  becomes 5; `compile-front.chiral` one comment line. Plus the `bin/chirality-bin`
  promotion. Basis: the B copy built in this run.
- **Blocking condition:** none. Lands before `E367`.
- **Related:** [[arcs/parts/lowering-and-emit-LE70]], [[banks/erasure]].

## Residue for the orchestrating session

1. The roster row's `req` cell reads `1`; the comment half serves requirement 4.
   This design's frontmatter reads `1, 4`.
2. `docs/definitions/status-ledger.md:203` cites *"`st-pois-defunc`,
   `lib/lowering/upper/closconv.chiral` line 692"* as `E187`'s channel. It
   was already a stale line and names a def that is gone once LE74 lands; the
   channel is `u-dsk-fam`, `closconv-driver.chiral:200-210`.
3. `E187`'s cells, `docs/elements/catalog.md:508` and `docs/elements/ledger.md:331`,
   describe `CState` as `(cstate fams ho pois dsk)`, the shape LE74 retires. A
   dated note at LE74's build. The copies at `docs/arcs/enforcement-arc.md:1533`
   and `:1535` sit in the enforcement lane's file.
4. `docs/decisions/decision-def-partition.md:147` names `st-pois-defunc` as the
   source of `skipped: defunctionalization-refused`; since `E256` it is
   `u-dsk-fam`.
5. `E315`'s SPEC (`:256-257`) counts nine `cstate` sites and a four-field
   `CState`. If LE74 lands first its step 0 re-takes six sites and three fields;
   if `E315` lands first, LE74's edit list is re-taken on HEAD.
6. `E184`'s SPEC (draft; `:92`, `:308`) and `docs/examples/E184-def-fate-sum.md:346`,
   `:621` plan a step that rewrites `st-pois-defunc`'s arguments. `LE70`'s
   residue item 2 already names the SPEC stale; LE74 removes the step's target.
   A revisit trigger for `enforcement/N1`, the enforcement lane's.
7. Owed research, unpinned: rustc's `dead_code` lint on a never-read field
   (§2, prior art). Nothing blocks on it.
