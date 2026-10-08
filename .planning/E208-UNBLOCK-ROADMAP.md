# E208 unblock roadmap

The enforcement lane's session roadmap, opened 2026-10-04. One blocker, worked
end to end: `E208`, the gate judge floor, built whole, so the crypto lane can
write its gates natively. The author, 2026-10-04, verbatim: *"No we need all
parts fleshed out no cutting corners"*, *"the gates and requirements are a big
priority to unlock crypto"*, and *"make this specific sessions roadmap to fully
cover this blocker"*.

This file is a session's plan and lives in the agent tier
(`.planning/protocol/placement.md:60`). It holds order and gates. Every rule it
leans on lives in the protocol documents it cites. The element's own facts
live in its SPEC. When a wave lands, its row here moves and the commit says so.

## What done means

1. `E208` reads `built` in `docs/elements/ledger.md`, its roster row
   `enforcement/N10` reads `built`, and `docs/definitions/status-ledger.md`
   carries its rung, every step of the SPEC landed: the pure core, the floor,
   the builder library and the floor phase, the dispatch-table reader, the
   witness switched under the port protocol, the closure rows, the reach census,
   and the dead orchestrator deleted.
2. `bash tools/test/run-tests.sh` ends `gate PASSED`, with every mutant the
   SPEC's §4 names killed and the compiler blob byte-identical across each step
   that claims no closure change.
3. The floor carries every observation the crypto lane's gates make. The
   inventory of wave 0 lists them, and each row reads covered by a named
   primitive. A crypto judgment the floor cannot make is a gap this roadmap
   closes, inside `E208` or under a roster row that lands before step 3.
4. The crypto lane holds the native gate form, written into
   `.planning/DISPATCH-QUEUE.md`'s crypto block, and its hold on the suite is
   released there.

Out of this roadmap, named so nothing reads as dropped: the crypto SPECs' gate
rewrites (`E205`, `E206`, `E207`) are the crypto lane's own revisits
(`.planning/DISPATCH-QUEUE.md:764`); the SPECs of `E209`, `E210`, `E211` and
`E213` follow `E208` on the enforcement queue; every other gate port is
`enforcement/N39`.

## The rules each wave runs under

| rule | where it lives |
|---|---|
| at most three agents live, one stage of one unit each, one writer per file, one agent on the gate | `docs/decisions/decision-dispatch-cadence.md`, `.planning/protocol/dispatch.md` §The two standing rules |
| what a stage prompt carries, its `FD` rows included | `.planning/protocol/dispatch.md` §What a stage prompt carries |
| every stage states prior art; research goes out before the stage it feeds | `.planning/protocol/workflow.md` §Every stage looks outward |
| a call the tree settles goes to reconcile; proper, not at all, or proper and smaller | `.planning/protocol/reconcile.md` |
| a return is a claim, checked at the thing itself | `.planning/protocol/dispatch.md` §Verifying a return |
| compiler source owes the build rule up to `C4` | `docs/definitions/working-discipline.md` §The build rule |
| commits by pathspec | `docs/definitions/working-discipline.md` §Commits |
| the suite's verdict read against the saved baseline | `.claude/skills/gate-check/SKILL.md` |

The crypto lane works in the same tree. It writes `records/findings.md`,
`records/author-calls.md` and `.planning/DISPATCH-QUEUE.md` too, so a row in any
of the three is appended at the end and its id re-read just before writing.

## Wave 0: the facts the SPEC still lacks. Running

Dispatched 2026-10-04 as `deleg_5cacba40`, three agents, none on the suite.

| unit | stage | writes | returns |
|---|---|---|---|
| child run with a deadline, stdout and stderr apart | `research` | one `FD` row, pins under `.planning/sources/` | the Linux primitive set (pidfd, poll, wait4, kill, two-pipe drain) and how lit, Go, nextest, Python and coreutils `timeout` use it |
| `enforcement/N10`'s design against `:546` and `:698` | `revisit` | `docs/arcs/parts/enforcement-N10.md`, one `EN` row | the verdict, and what the SPEC must change |
| crypto's gate judgments against the floor | read-only inventory | `.scratch/E208-crypto-gate-inventory.md` | one row per judgment, covered or GAP |

**What wave 0 returned, for wave 2.** FD-100: every pinned runner holds the
deadline in the parent, kills the process group, keeps exited apart from
signaled, and drains both pipes at once; on Linux that is `poll` with a timeout
over stdout, stderr and a `pidfd_open` descriptor, reaped by `waitid(P_PIDFD)`,
killed by `kill(-pgid)`. Measured against the tree: `nb-cmd-child` redirects fd 1
only (`lib/lowering/tal/sys.chiral:1224`), `nb-sys-wait4` passes options 0
(`:437`), and `nb-sys-poll` exists (`:302`) and `nb-run-cmd` never calls it. So
the deadline and stderr gap lands in `nb-run-cmd`, inside the compiler closure.
EN-54 adds two SPEC obligations: `bin/chirality:56` honours `CHIRALITY_COMPILE`,
so `judge_build` calls `bin/chirality-bin` directly; and a judge declares no
extern, so the floor uses `open-rw` and `fd-close` (`lib/ports/fd.port:22`, a
linear `Fd`), whether a read-write open suits a judge's inputs unmeasured. Owed
research: pins for `go test`'s generated main and dune's test stanza (EN-54).

**Verify on return:** open every pin and the row's quotes
(`tools/xlat/xlat.sh unpinned` exit 0); read the revisit's amendments at their
lines; spot-check the inventory's citations, every GAP row in full. Commit the
first two by pathspec. The inventory stays in `.scratch/` and is cited by path.

## Wave 1: settle each gap's home

Input: the inventory's GAPS section and the wave 0 `FD` row. Expected gaps,
from the reading at `lib/runtime/proc.chiral:32-34` and `:117`: a deadline with
a kill, stderr captured apart, and possibly a digest comparator for pinned
sources (`tools/test/keccak-p.sh:123-124` compares sha256 in shell) and
multi-needle mutant edits (`.planning/DISPATCH-QUEUE.md:764`).

Per gap, in order:

1. **Prior art first.** A gap the wave 0 row does not cover gets its own
   `research` run before anything else touches it. A digest comparator owes
   one on whether a judge may lean on `lib/crypto/` it may later judge, which
   is `records/author-calls.md:545`'s closure condition turned on the floor.
2. **Where it lives.** Three homes, each with a cost the decision states:
   `lib/evidence/` (outside the compiler closure, no build rule), a `.port`
   plus `lib/runtime/proc.chiral` (outside the closure, but `raw-proc-spawn`
   lowers through `nb-run-cmd` at `lib/lowering/tal/sys.chiral:1142`), or
   `nb-run-cmd` itself (inside the closure, the full rebuild and fixpoint).
3. **Reconcile, then the author.** Each fork runs `reconcile.md`'s method. A
   `DISSOLVED` verdict gets its adversarial check as the next serial dispatch.
   A fork left `NARROWED` or `STANDS` goes to the author one call at a time,
   plain summary first, and the ruling is written to its row the same turn.
4. **The row.** A gap inside `E208`'s reach becomes a SPEC step in wave 2. A
   gap that is its own unit (a spawn primitive in the compiler closure is the
   likely one) gets a roster row by a `revisit` of its arc, then the full
   pipeline in wave 1b. `concurrency/CC6` (`docs/arcs/concurrency-arc.md:152`)
   already gates the spawn's drain order under a timeout, so its arc is read
   before a row is opened, and a second owner for one routine is the collision
   `arc-open` exists to catch.

**The gaps as the inventory sorted them, 2026-10-04:**

| gap | what | home | where it goes |
|---|---|---|---|
| deadline and kill | a fourth outcome, timed out, never exit 124 | `nb-run-cmd`, inside the closure, surfaced in `proc.chiral` | `records/author-calls.md:703`, reconcile; then 1b |
| stderr apart | a second pipe drained with stdout, `Child` carrying it, `ob-stderr` | the same routine, landing with the deadline | `:703` |
| digest of a pin | `sha256sum` in `keccak-p.sh:123-126` and E207 P1 | `lib/evidence/` under `crypto-primitives/K24` | already `:700`, the crypto lane's; research on FIPS 180-4 vectors goes out now so `:700` can be reconciled with its pins |
| mutant text edits, multi-needle | a pure `gj-edit` refusing unless each needle occurs once and the text changes, and a scratch write | `lib/evidence/gate-judge.chiral` | an `E208` step, wave 2 |
| substring of a diagnostic | `ex-contains` or a computed `ob-int` | `lib/evidence/expect.chiral` | wave 2 decides, stated |
| hex text | `hex->bytes`; the two parsers are private to `lib/protocol/` | beside K24's pin reader or `lib/prelude/string` | wave 2 names the home |

Each interim the inventory offered (a shell `timeout`, `2>file`, a `pv-external` digest) is refused under `:546` and `reconcile.md` §Proper or not at all, and none enters the SPEC. Two facts the SPEC must measure and state: whether a judge started under `ulimit -s unlimited` passes it to its child, and how `gj-read-path` handles the 2.7 MB KATSHAKE256 pin.

**Wave 1b, only if a gap earned a row:** `element-design` → `pipeline-audit`
DESIGN → mint → `design-to-spec` → `pipeline-audit` SPEC → implement, under the
build rule. It lands before `E208`'s step 3, whose fixture judge is the first
caller of `gj-run`.

## Wave 2: the SPEC, complete

One `revisit` of `docs/elements/specs/E208-gate-judge-floor-adopted-native-SPEC.md`,
then its audit. Serial, one writer on the SPEC.

1. **Revisit**, trigger `:698` with the wave 0 and wave 1 results. It carries:
   - judges as raw `.chiral` plus `.port`: `prog/gate-registration.prog` and
     `tools/test/samples/e208_floor_judge.prog` become `.chiral` modules with
     an entry def named by `chirality compile FILE --entry NAME`
     (`bin/chirality:91-97`), the judge marker and the witness's scan set
     (SPEC `:83-85`) rewritten to match, and the FLAG at `:132-141` replaced by
     the ruling;
   - `gate-judge.chiral` declares no extern: `openat`, `close` and every
     crossing come from a `.port`, so the SPEC's `:165` row and step 2 change,
     and whether that needs `tool-authority/TA1`'s `openat` in
     `lib/ports/file.port` first is measured and stated;
   - every primitive wave 1 placed in `E208`, as a step with its own rows and a
     run mutant each;
   - the re-measured fixes from the stopped audit
     (`/root/.claude/projects/-workspace-chirality/wip-2026-10-04/E208-SPEC-audit-partial.patch`,
     re-checked, never applied blind);
   - the N10 revisit's owed items;
   - prior art stated per step, citing the wave 0 `FD` row and any later one.
2. **Audit**, `pipeline-audit` SPEC level over `pack.py E208 --audit spec`. On
   PASS the orchestrator runs `pack.py E208 --mark audited`. On BLOCKED the
   FLAGs go to the author verbatim and the audit re-runs on the answers.

**Also checked before implement:** the N10 design asks that
`lowering-and-emit/LE22` land first (`docs/arcs/parts/enforcement-N10.md:323-324`),
and the SPEC reads nothing depending on it (SPEC `:583-587`). The audit rules on
which holds, with the reason in the SPEC. If `LE22` is owed first, it runs its
own pipeline here before wave 3.

## Wave 3: implement, step by step

One agent, serial, holding the suite. No other agent in this session runs it.
The crypto lane is already off it.

Per step:

1. **Baseline**: `gate-check` before the first step, its table refreshed after
   each verified commit.
2. **The step**, as the SPEC writes it, one commit. The closure check at every
   step: resolve `prog/compiler.prog`'s blob before and after, non-empty guard,
   `cmp`. A differing blob owes the full recipe to `C4`
   (`docs/definitions/working-discipline.md:23-50`).
3. **Its rows and mutants**, run, each mutant shown red on its pinned line.
4. **Verify**: the orchestrator runs `gate-check` and reads every new and moved
   line; the ledger, the roster and the status-ledger rows move with the step,
   as the SPEC's §Owed alongside lists.
5. **Commit** by pathspec, the measured counts in the message.

Order: steps 1, 2 and 3 first. Once step 3 is green the floor is buildable, and
the native gate form goes to the crypto lane early as a heads-up, marked as
the form and not yet the release of the hold. Then 4, 5 (the port protocol's
32-tree differential, its record row), 6, 7 (census seeded against `b1567cb`,
its first `CR-reach-1` row by `--record`), and 8.

A step that comes back failing is re-dispatched with what the attempt learned,
until it is solved (`dispatch.md` §The two standing rules).

## Wave 4: hand over

1. `gate-check` in full against the baseline; `ledger-lint` and the lens check
   beside it.
2. `E208` → `built` in the ledger and the roster; the status-ledger rung; the
   enforcement arc's resume state; `docs/goals/enforcement.md`'s condition-5
   figures cited to the census row (SPEC §Owed alongside).
3. In `.planning/DISPATCH-QUEUE.md`, appended: the native gate form (how a gate
   is laid out, a worked example from the floor's own phase, the deadline and
   stderr primitives), and the release of the crypto lane's hold on the suite.
4. Then the queue resumes at `E209`, `E210`, `E211` and `E213`'s SPECs on the
   floor's `lib/evidence/` homes.

## Author calls this roadmap may raise

Each goes to the author one at a time, plain summary first, only after
reconcile leaves it standing:

- where the deadline and stderr capture live, if wave 1 narrows and does not
  dissolve it;
- whether a judge may compare a digest through `lib/crypto/`, if that wave's
  research finds the closure condition bites;
- whether `LE22` lands before `E208`'s implement, if the audit cannot settle it
  from the tree.

## State

| wave | state |
|---|---|
| 0 | two of three landed and verified: FD-100 (`19875de`, 21 pins, `xlat unpinned` exit 0) and the `N10` revisit, AMEND, EN-54 (swept into `9700944` by the outside committer). The inventory failed on a provider stall at 2h28m with no file written, and goes out again |
| 0, closed | the inventory re-ran and landed at `.scratch/E208-crypto-gate-inventory.md`; FD-103 pins the test-entry prior art EN-54 owed (swept into `6074d3e`) |
| 1 | running. Gaps sorted below; `:703` opened for the deadline and stderr home and sent to reconcile; FD research on SHA-256 for `:700` beside it |
| 1, digest | `:700` DISSOLVED into [[decisions/decision-pin-digest]], its check HOLDS (§9): a SHA-256 test instrument in `lib/evidence/` under `crypto-primitives/K24`, the crypto lane's row. Two preconditions K24's design owes: 32-bit words as masked `I64` or a wait on the `Bits n` family (`:626`, `:668`), and how its constants are made before `SY6` lexes hex |
| 1, spawn | `:703` NARROWED by its check (`59de0fc`): what to build is settled, which arc seats the row is with the author |
| 1b | waits on the author's answer to `:703` |
| 1c | `tool-authority/TA1`, the read-only open E208's step 2 needs (SPEC :305-317, `O_RDWR` measured refused `EACCES` and `ETXTBSY`): its full pipeline on its own arc, landing before step 2. Design dispatched |
| 2 | the SPEC revisit landed in two parts, AMEND, EN-55 (`4ecb3d1`): raw `.chiral` judges, no extern on the floor, four `gj-run` outcomes, step 2b `gj-edit`, `ex-has`, chunked read. SPEC audit dispatched |
| 2, closed | SPEC audit PASS, `status: audited` |
| 1c | TA1 minted `E240` (`c03033c`); its SPEC landed in `4ec71cc`, audit next; a tool-authority arc revisit is owed before its implement |
| 1b | `N52` opened (EN-56); its design landed in `4ec71cc`, audit next |
| 3 | step 1 built, swept into `4ec71cc`: `lib/evidence/expect.chiral` 133 lines, `test-floor.chiral` 1023 to 908, compiler blob 857,342 B `cmp` identical, Phase 2 output identical, 26 e168/e170 fixtures 14 compiled and 12 refused with identical diagnostics, suite `exit=0` 494 passed before and after, 55 docs citations repointed in 21 files. Step 2 waits on `E240`, step 3 on `N52` |
| 4 | waiting on wave 3 |

| 3, steps 2 and 2b | built 2026-10-05: `gate-judge.chiral` 330 lines, no extern (`1f997c2`, `d92a7ef`); blob 857,455 B cmp identical across both; suite 494 passed, gate PASSED before and after each; 2b's probe 11 passed, its mutant M-E killed by E2; rows E1-E6 land with step 3 |
| 1c, closed | `E240` built (`89133aa`, `7c7686e`): C1==C2==C3 1,261,944 B, suite green under the candidate and after promotion |
| 1b | `N52` minted `E241` (`fe675d1`); SPEC written (`1f997c2`), audit running; its build (steps 1-3, three rebuilds) gates `E208` step 3 |
| 1b, E241 steps 1-2 | built. Step 1 `75a9ba8`/`e299c0e`, pin `c8e7bc2`. Step 2 source `bdf3a44`, promoted `526cab9` (C2 = C3 1,532,280 B; growth accounted, +20,480 B per output for 16 runtime entries), pin `1e62c68`; suite 494 passed, 96 roots, gate PASSED with the promoted binary. Owed: the cgroup probe, the crashed-runner GAP row, step 3 (`nb-run-elf`) |
| 1b, E241 steps 1-3 | built. Step 2's cgroup probe passed (`3a52af9`, GAP-33). Step 3: sources `7bab21b` (swept unverified) and `34af25c` with the promoted binary (C2 = C3 1,536,376 B), pin `b21e2e5`, floor deadline 1 s from a 14.63 ms slowest floor ELF; suite 496 passed, 96 roots, gate PASSED. E241's gate (step 4) and E240's judge land on E208's floor after step 3 |
| 3, step 3 | dispatched: the builder library, the floor's own phase, the first judge |
| 3, step 3 | built (`638e264`): phase 41, 21 of 21, suite 517 passed, gate PASSED, blob cmp identical; SIGKILL reads signaled 9 through `gj-run` |
| 4, hand-over | done (`a2619eb`): the native gate form and the release of the suite hold written into the queue for the crypto lane. Owed: the M-T cgroup leak in E241, check P's exemption for `judge.sh`, then E208 steps 4-8 |
| 4, step 4 | built: `lib/evidence/dispatch-table.chiral` (`dt-phases`, `dt-declares-out`, `dt-reason`, `dt-judge-builds`), fixture `e208_table.txt`, rows D1-D5; M-D killed [D1], M-D2 killed [D3]; phase 41 28 of 28, suite 524 passed, 96 roots, gate PASSED, compiler blob 897,657 B cmp identical. Next: step 5, the witness switched |
| 4, step 5 | built (`ae691f2`): `prog/gate-registration.chiral`, registration.sh reduced to 54 lines; registration 15 of 15; port protocol 33 of 33 trees agree (N=26), native base holds all nine shell rows (EN-58); suite 530 passed, 96 roots, gate PASSED; pretty.sh G8(e), M26 green; compiler blob 897,657 B cmp identical. Owed: G8's escape for a non-build line reading a judge-naming variable. Next: step 6, the closure rows |
| 4, step 6 | built (`ff81bdc`): C1, C2 in `prog/gate-registration.chiral`; registration.sh resolves both blobs and hands `compiler-closure`/`judge-closure` keys (76 lines); base closures 61 and 20 keys, shared 14 (prelude/ports only); MC1 pinned C1:bad C2:bad (compiler closure 65, gains evidence/ddc, expect, gate-judge, runtime/proc), MC2 pinned C1:ok C2:bad, both real scratch trees, resolves only; C2 bounded to this judge (E219 reader's surface/sexp not refused); registration 19 of 19; suite 534 passed, 96 roots, gate PASSED, run over the tree with step 8's deletion in place; pretty.sh G8(e), M26 green; compiler blob 897,657 B cmp identical. Next: step 7, the reach census |
| 4, step 8 | built (`47de70b`): `lib/evidence/harness.chiral` deleted; `docs/examples/INDEX.md:80` E33 row repointed to `prog/samples/a5_proc_spawn.prog` and `lib/evidence/gate-judge.chiral`; `grep evidence/harness` over lib prog tools bin empty; compiler blob 897,657 B cmp identical; ledger-lint output identical before and after (438, no new dangling citation); suite not run (step 6 held it) |
| 4, step 7 | built (`8558982`): G9 in `prog/gate-registration.chiral` over `tools/test/census/gate-reach.chiral` (35 entries; `enforcement/N55` registered for `wield.prog`, EN-59); M12-M16 killed; `registration.sh --record`; registration 25 of 25; suite 540 passed, 96 roots, gate PASSED; blob 897,657 B cmp identical |
| 4, closed | E208 built (`82f20ee`): CR-reach-1 `shell=12930 native=4461 reached=3398`; roster N10, ledger, catalog built; status-ledger row on ENFORCED (every named mutant runs and is killed; the part no mutant reaches, G8's variable read, is named in the row as the rung requires; `82f20ee`'s message said GATED, UNPROVEN, which the row's placement corrects) (EN-59, owed to the next `N10` revisit); goal condition 5 cites the census (PRB-68) |
