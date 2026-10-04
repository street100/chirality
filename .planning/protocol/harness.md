# Harness

Which tools a session holds, and how the procedure in this directory maps onto
them. The tree's procedure was written under Claude Code. A session may now run
under Hermes Agent instead, with the same model family and a different tool
surface. The rules do not move: `dispatch.md`, `workflow.md` and
`docs/decisions/decision-dispatch-cadence.md` hold them, and this file holds
only the mapping.

## The skills load from `.claude/skills/` under both

Claude Code reads `.claude/skills/` by convention. Hermes reads it because the
profile lists it: `hermes config get skills.external_dirs` returns
`/workspace/chirality/.claude/skills`, set 2026-10-04. `hermes skills list`
then shows all nine with source `external`, and `skill_view(name='revisit')`
returns the tracked file. A fresh profile or a fresh sandbox lacks the setting,
so a session that cannot load a skill by name runs:

```
hermes config set skills.external_dirs '["/workspace/chirality/.claude/skills"]'
```

Hermes's own project tier, `<root>/.hermes/skills/` and `<root>/.agents/skills/`
behind `hermes skills trust`, was rejected: it would move the skills off the
path `docs/decisions/decision-ai-tier.md` fixes, and an external dir is
read-only to the harness, so a curator pass cannot archive a tracked skill.

## The tool names

A skill or protocol line that names a Claude Code tool means the Hermes tool in
the same row.

| Claude Code | Hermes | note |
|---|---|---|
| `Agent` / `Task` | `delegate_task` | see §Dispatch |
| `Read` | `read_file` | reads PDF, docx and SQLite as text too |
| `Grep`, `Glob` | `search_files` | `target='content'` or `'files'` |
| `Edit` | `patch` | fuzzy match; re-read before a second try |
| `Write` | `write_file` | refuses an existing file not read this session |
| `Bash` | `terminal` | cwd and exports persist across calls |
| `WebFetch` | `web_extract` | returns markdown; long pages spill to a file it names |
| `WebSearch` | `web_search` | |
| `TodoWrite` | `todo_list`, deferred | load with `tool_describe` |
| none | `execute_code` | a Python kernel that calls the tools in a loop; filters a large output before it enters context |
| none | `session_search`, deferred | recall a past session's transcript |

`research/SKILL.md` names `WebFetch` for a page only a fetch reaches. Under
Hermes that is `web_extract`, and the pin rule is unchanged: the verbatim text
of the sections needed, pinned `transcribed`.

## Dispatch

`delegate_task` is the dispatch tool. Read against the standing rules:

| harness fact | measured | what the tree's rule makes of it |
|---|---|---|
| concurrency ceiling | `delegation.max_concurrent_children` is 10 | the tree's ceiling is three per session (`decision-dispatch-cadence.md:21`). The harness allows more and the session holds itself to three |
| depth | `delegation.max_spawn_depth` is 1 | a dispatched agent cannot dispatch. Every stage is one level under the orchestrator, which is the shape `dispatch.md` already describes |
| what a child knows | nothing of the conversation | the stage prompt is the child's whole context, so the `dispatch.md` §What a stage prompt carries table is mandatory under Hermes |
| when a result returns | after the orchestrator's turn ends | a background dispatch hands back only when the turn closes. Dispatch, finish the work that does not depend on it, end the turn. Polling the transcript to wait is the failure mode |
| what a child may call | everything but `delegate_task`, `clarify`, `memory`, `cronjob` | an author-tier FLAG cannot reach the author from a child. It comes back in the return and the orchestrator carries it, as `dispatch.md` §When a stage comes back BLOCKED already requires |
| structured return | `output_schema` on a task | a verifier's per-claim verdicts come back as JSON the orchestrator checks field by field |
| model | inherited from the parent unless `delegation.model` is set | the crypto lane's `model: opus` is the default here |
| live view | each task writes a transcript under `~/.claude/hermes/cache/delegation/live/` | read it to diagnose a stuck child. It does not count as verifying a return |

**A child's report is a claim.** The harness says so in its own tool text, and
`dispatch.md` §Verifying a return already treats it that way. Check the thing
itself.

**One agent on the gate holds under Hermes too.** `terminal` with
`background=true, notify=true` runs `tools/test/run-tests.sh` while the turn
continues, and that run is the session's one gate slot. A dispatched child must
not run the suite beside it.

## The gates, timed under Hermes

Measured 2026-10-04 at `05af4bf` on a 12-CPU container, through `terminal`:

| command | wall | result |
|---|---|---|
| `python3 tools/lens/lens.py check` | 0.2 s | `224 row(s), 1 finding(s)`, the finding LN on LIM-26 |
| `python3 tools/ledger-lint/ledger-lint.py` | 1 min 54 s | `309 violations found, 13 element homes owed, 87 author calls owed, 188 lens rulings owed, 2 checks that checked nothing` |
| `tools/test/run-tests.sh` | not timed | `exit=0`, `assertions: 494 passed, 0 failed`, `compile-only: 96 roots built, 0 failed`, `chirality test: gate PASSED` |

The ledger-lint wall is the reason it runs through `terminal` with a timeout of
300 and never inside `execute_code`, whose limit is five minutes for the whole
script.

## What this file does not decide

- Whether Hermes replaces Claude Code for this tree. Both can run. The tracked
  skills and protocol serve either, and nothing here is harness-specific beyond
  this file and the one profile setting.
- Hermes's profile-level skills under `~/.claude/hermes/skills/`. They are
  machine state outside the repository. A procedure this tree needs belongs in
  `.claude/skills/`, tracked, per `placement.md`.
