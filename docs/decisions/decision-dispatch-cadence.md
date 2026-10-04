---
node: decision-dispatch-cadence
layer: decision
related: [decision-inspiration-policy, arcs/presentability-arc, elements/README, index]
status: settled
updated: 2026-10-03
---

# Decision: dispatch cadence, at most three agents live

**Settled by standing author directive.** It governs how every queue in this
repository is worked: the pipeline (example, audit, spec, audit), the doc-audit
and doc-cleanup passes, the `.planning` consolidation, and any lane that
dispatches a subagent.

The sources it was stated in are quoted below, so the directive can be checked
against them.

## The directive

**At most three agents live at once. Each runs one stage of one unit of work.**
Raised from one by the author on 2026-10-03, in session: *"update serial limit
to 3"*. Until then the directive read "one stage at a time, one agent at a
time. Not a batch, not a wave, not three", and §The sources quotes it as it
stood.

The count is per orchestrating session. The author ruled it the same day,
asked whether the limit counts another session's agents: *"3 per session"*. Two
sessions in the tree may have six agents live between them.

Within a unit the cadence is still serial: a unit's next stage goes out only
after its previous stage has returned and been merged. The three slots are for
different units.

It overrides every parallel-waves protocol written anywhere in this tree,
including the ones the pipeline documents describe for themselves.

## What three live agents must not share

The limit was one because concurrency broke this tree twice on 2026-09-04, when
three to five agents ran at once on disjoint write sets. One agent's `git stash`
swallowed another's uncommitted work. Two agents collided through `diag.sh`'s
tree-wide `grep '(r-relayed '`, and the gating floor went red. A disjoint write
set is not disjoint when a command reads or rewrites the whole tree. Three
slots are safe only under these conditions, and a dispatch that cannot meet
them waits for a free tree. The count is per session, but the conditions hold
across the whole tree: an agent of another session writing `records/findings.md`
holds that file. Before a dispatch, the session reads `git status --short` for
another lane's uncommitted work on the files the stage would write.

- **One writer per file.** No two live agents may write the same file. The
  appended registers are single files: `records/findings.md` numbers its `FD`
  rows by the last one, so two research runs at once take the same number. At
  most one live agent writes each of `records/findings.md`,
  `records/author-calls.md`, `.planning/DISPATCH-QUEUE.md` and any one `INDEX`.
- **One agent on the gate.** A stage that runs `tools/test/run-tests.sh`,
  builds or promotes the compiler, or changes `lib/`, `prog/` or `tools/` runs
  as the only such stage live. Reading stages (research, design, audit) may run
  beside it. The gate reads the whole tree, so two writers under it break each
  other's runs.
- **No tree-wide git.** A live agent does not stash, reset, check out, rebase
  or commit. The orchestrator commits, by pathspec, after it verifies each
  return.
- **Verified one by one.** Each return is verified on its own, against
  `protocol/dispatch.md` §Verifying a return, before its commit. Three returns
  are three verifications. They are never one combined pass.
- **A commit is checked on the branch.** Two sessions committing within a second
  of each other race on the branch ref. On 2026-10-03 the crypto session's
  commit `4da2dad` was built on `b360db9`, and `b0f1bc3`, committed one second
  earlier, fell off the branch with its files left staged. After each commit,
  `git merge-base --is-ancestor <sha> HEAD` confirms it landed. A commit that
  fell off is committed again from the same paths, once the working tree is
  confirmed to match it.
- **A partial commit of a shared file starts from HEAD.** To commit one's own
  rows of a file another session also appends to, take HEAD's copy and append
  one's own rows. Never take the working copy and cut the other session's rows
  out: that session may have committed them in the meantime, and the cut then
  deletes them from the branch. `a823540` did this to EN-50, and `0893a67`
  restored it.

## What follows from it

- No sweep. Three is a ceiling and not a wave size. The first consolidation
  pass was dispatched over all 138 remaining `.planning` files at once and was
  stopped for this reason (`records/consolidation-handoff.md`). Iterative passes,
  each checkable.
- No worktree fan-out. Every agent shares one tree, under the conditions above.
- Each run updates its own `INDEX` row, under the one-writer condition.
- A free slot is filled from the queue in its order. The orchestrator does not
  hold a slot open for work it has not scoped.

## What it does not decide

It says nothing about whether a stage runs in a subagent. That is a separate
standing rule, and it points the other way: the main session dispatches and
does not implement (`CLAUDE.md`, "You are the orchestrator", and `docs/decisions/decision-scope.md`,
"How to work here"). The cadence constrains how many agents are live at
once. It is at most three.

## The sources, and where they disagree

Six sites carried the one-agent directive on 2026-09-01, before the 2026-10-03
raise. Verbatim, so the history above can be audited:

| source | what it says |
|---|---|
| `CLAUDE.md`, "You are the orchestrator" | "Cadence is serial. One run at a time." Standing user directive, "it overrides the parallel-waves protocol the pipeline docs describe". Carries the four consequences above. |
| `.planning/SCRIBA-UNBLOCK-MAP.md`, "Dispatch queue" | "Cadence is serial: exactly ONE agent live at a time." Standing author directive, overriding the parallel-waves text that section used to carry. |
| `.planning/USER-LAYER-PIPELINE-PLAN.md` §1 | "these runs go serially, one at a time", standing user directive, "which overrides `CLAUDE.md`'s 'parallel waves' guidance for pre-runs". §4 is titled "The serial queue". |
| `.planning/USER-LAYER-TRACKER.md` | "Cadence: SERIAL. One stage at a time, one agent at a time." |
| `.planning/DOC-AUDIT-QUEUE.md` | "Cadence: serial. One document at a time, one agent at a time. Not a batch, not a wave, not three." |
| `docs/decisions/decision-scope.md`, "How to work here" | "Serial dispatch: exactly ONE subagent at a time. Standing user directive. Launch one, wait, merge, launch the next." |

Three disagreements, all recorded rather than smoothed:

1. **Each source names a different document as the one it overrides.**
   `SCRIBA-UNBLOCK-MAP` says it overrides `.planning/USER-LAYER-PIPELINE-PLAN.md`
   §1. That file and `USER-LAYER-TRACKER` both say they override `CLAUDE.md`.
   `CLAUDE.md` says it overrides "the pipeline docs". The citation is circular,
   and the `CLAUDE.md` half of it is stale: `CLAUDE.md` carries no parallel-waves
   text today and states the serial directive itself. **This note is the
   authority; nothing in the tree is left to override.**

2. **The unit differs across sources.** "One run" (`CLAUDE.md`,
   `USER-LAYER-PIPELINE-PLAN` §4), "one agent live" (`SCRIBA-UNBLOCK-MAP`),
   "one stage, one agent" (`USER-LAYER-TRACKER`), "one document, one agent"
   (`DOC-AUDIT-QUEUE`). A run is four stages, so the stage is the strictest
   reading, and it is the one `CLAUDE.md`'s own consequence clause agrees with:
   the next **stage** is dispatched after the previous one returns.
   **The binding unit is the stage.**

3. **"User directive" against "author directive".** Four sources say user, one
   says author, `records/consolidation-handoff.md` says author. Same person, and
   no source disputes the authority. Recorded because the phrasing differs. The
   origin is not in doubt.

Two tracked sources scope the rule to their own queue rather than to the repo:
`docs/arcs/presentability-arc.md` says its two working queues "run serial, one
document and one agent at a time, by standing user directive", and
`records/consolidation-handoff.md` states it for the consolidation. Both are
tracked and both remain correct as local restatements. This note is what they
are instances of.

`.planning/SCRIBA-UNBLOCK-MAP.md` was queued for archive once this hoist landed.
It is **not** archived, and the reason is written down here because the queue
will ask again: it is still the cited slice authority for the E96-E100 wave
(`docs/elements/catalog.md:418`), for the S17 arena decomposition that the E81,
E89, E90 and E91 examples and specs cite by section, and for E95's ground truth.
Its S12(d) ruling also carries a guardrail with no tracked home: `Sock` stays
`porttype`, and when real spawn returns, handing a socket to a child is a
transfer crossing that consumes the linear cap, never a re-demotion to `data`.
Until that lands somewhere tracked, the file is a KEEP.

## Why this tier

A decision is answerable and a definition is not (`MAP.md`, "The doc tier sorts
by role too"), and serial against parallel is answerable. `decisions/` is not
scoped to the language: it already holds `[[decision-inspiration-policy]]`,
which governs what external material may be read while an element is built, and
`[[decision-license]]`. `records/` was rejected because a record row is a claim
beside a measurement and this is neither. `PRINCIPLES.md` was rejected because
it is the locked spine about the language. `CONTENTS.md` and `[[index]]` link
the decisions rather than carry them, and they link this one.
