---
name: gate-check
description: >-
  Run chirality's three mechanical gates (the suite, ledger-lint, the lens check)
  against a saved baseline and report what moved, per phase and per check. Use
  when verifying a returned stage, before a commit, after a promotion, or when
  asked "is the tree green", "did that change anything", "run the gates". Reads
  the tree and writes nothing in it.
---

# gate-check: the three gates, beside the run before

Produce exactly **one** comparison per run, then **stop**. It is the mechanical
half of `.planning/protocol/dispatch.md` §Verifying a return: the rows *a gate
is green* and *compare the count and the per-check distribution against the run
before*. It does not judge whether a citation's sentence is true. That row of
the table stays a reading.

## Hard rules

**One agent on the gate.** The suite reads the whole tree and builds compilers.
`docs/decisions/decision-dispatch-cadence.md` §What three live agents must not
share makes this run the session's only gate stage while it is live. Before
starting, read `.planning/DISPATCH-QUEUE.md`'s latest resume block for a lane
holding the suite. On 2026-10-04 the crypto lane held off it until `E208`
lands, and the enforcement lane owned it.

**Nothing is written in the tree.** Outputs go to the scratch directory
(`$TMPDIR` under Hermes, `/tmp` elsewhere). A finding that the gates turn up is
reported. Fixing it is a separate stage with its own artifact.

**A comparison needs a baseline.** If no baseline exists, this
run takes one and says so, and the report is the baseline itself.

## Step 1: the three runs

From the repository root. Each writes one file.

```
S="${TMPDIR:-/tmp}/gate-check"; mkdir -p "$S"
bash tools/test/run-tests.sh            > "$S/suite.txt"  2>&1; echo "exit=$?" >> "$S/suite.txt"
python3 tools/ledger-lint/ledger-lint.py > "$S/lint.txt"   2>&1
python3 tools/lens/lens.py check         > "$S/lens.txt"   2>&1
```

Measured 2026-10-04 on 12 CPUs: the lens check takes 0.2 s and ledger-lint
1 min 54 s. Under Hermes run the suite with `terminal(background=true,
notify=true)` and the other two in the foreground while it runs, since neither
writes. Never put any of the three inside `execute_code`, whose limit is five
minutes for the whole script.

## Step 2: reduce each to its verdict lines

| gate | the verdict | the distribution |
|---|---|---|
| suite | its `exit=` line and the `assertions:` / `compile-only:` / `gate` summary lines it prints last | every line matching `FAIL`, with its phase header above it |
| ledger-lint | the last line, `ledger-lint: N violations found, …` | `grep -oE '^\s*\[[A-Z]+\]' lint.txt \| tr -d ' []' \| sort \| uniq -c` |
| lens | the last line, `lens: N row(s), M finding(s)` | the `[XX]` lines above it |

`[ok]` lines in the lint output match the finding shape. Skip them.
`.planning/protocol/placement.md` records a count that included them for four
days.

## Step 3: compare and report

Beside the baseline, one line per gate: the verdict before, the verdict now,
and the check tags whose count moved, with the delta. Then every new line, in
full. A check that lost findings is reported too: a fall is evidence only if
the check still reaches what it reached, and re-narrowing a check to make a
number fall is the gate-that-cannot-fail error (`placement.md` §Before you
commit).

**Report failures with their output. Say "green" only when the suite's exit
line read 0.** `docs/definitions/working-discipline.md` §Reporting. A phase that
printed `nobase` or skipped its mutants is named as skipped, and the goal file
records three such phases in a shallow clone
(`docs/goals/enforcement.md:125-127`).

## Baseline

Taken 2026-10-04 at `05af4bf`, the first run under Hermes:

| gate | verdict |
|---|---|
| ledger-lint | 309 violations, 13 element homes owed, 87 author calls owed, 188 lens rulings owed, 2 checks that checked nothing |
| ledger-lint tags | AI 231, AK 87, B 41, AH 17, FAIL 11, G 7, R 5, AN 5, OWED 3, F 3, VACUOUS 2, AE 2, AC 2, N 1, LN 1, I 1, AG 1, AA 1, A 1 |
| lens | 224 rows, 1 finding: LN on `records/lenses/limits.md:355` LIM-26 |
| suite | `exit=0`, `assertions: 494 passed, 0 failed`, `compile-only: 96 roots built, 0 failed`, `chirality test: gate PASSED` |

A `FAIL` token inside an `ok` line is a mutant's verdict reddening its gate,
which is the mutant doing its job: `M1 … verdicts G1:FAIL G2:ok G3:ok` is a
pass. Count the rows whose first word is `FAIL`. The bare token overcounts.

The baseline moves when the orchestrator says it moves: after a verified commit,
re-run and replace this table. A baseline that drifts on its own compares a run
against itself.

## Done

- Three files in the scratch directory, and nothing in the tree changed
  (`git status --short` reads as it did before the run).
- Final message: the three verdict lines, each beside its baseline, every check
  that moved and every new failure line in full. Stop.
