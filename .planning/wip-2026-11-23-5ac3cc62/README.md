# Paused builds, 5ac3cc62, 2026-11-23

The author paused the session ("pause work sub running low"). Two builds were stopped mid-run on shredtower; their uncommitted source changes are saved here as patches (`bin/chirality-bin` excluded, regenerate it).

| patch | element | base | state when stopped |
|---|---|---|---|
| `e393-build.patch` | E393, the Pty and Secret routines (SPEC `docs/elements/specs/E393-pty-secret-externs-reach-routines-SPEC.md`, Phase 194) | `b50d046e` | build agent mid-run; agreement, Phase 194 and suite not yet reported; record LE-55 reserved |
| `e398-build.patch` | E398, a default-only case lowers (SPEC `docs/elements/specs/E398-default-only-case-lowers-default-SPEC.md`, Phase 193) | `ca78647f` | build agent mid-run; not yet reported; record LE-56 reserved |

To resume: a fresh worktree of HEAD, `git apply --3way <patch>`, then run the build rule (`docs/definitions/working-discipline.md`) on shredtower through `tools/contain/remote.sh -w`: the generation sequence, the SPEC's phase with its mutants, the full suite against HEAD's base; land under the queue's LOCK. The agent worktrees `.claude/worktrees/agent-a47f9818b1e1eb8f1` (E393) and `agent-a53a2d3c4470d5dbe` (E398) also still hold the trees, binaries included.

## Owed before the author installs the seal root helper

A security review of `6bf55575` (MEDIUM) found that `overlay()` in `tools/contain/shredtower-seal-root.sh` still has root resolve paths through shea's live tree (`find` then `cp -P` per path), a symlink race, and that the fix dropped the old `cd "$DIR"` descriptor pin. Fix before install: do the overlay copy as shea (`setpriv --reuid --regid --init-groups -- tar -C "$DIR" ... -cf - | tar -x --no-same-owner -C "$SNAP"`) so every path component gets the kernel's permission checks, then re-check the extracted tree, rejecting any entry that is not a regular file, directory or symlink. The helper is not installed and its install refuses at HEAD, so nothing is exposed meanwhile.

A further review of the same commit found two more, also owed before install:
- HIGH: install and run read object bytes through an `alternates` link to shea's `repo.git`, so shea can supply the helper and pin bytes root installs. Fix: fetch the commit into a fresh root-owned repository with `git fetch` (objects rehashed on receipt, `--no-write-commit-graph`, `core.commitGraph=false`, no alternates), and have the author pass the expected sha256 of the helper and of each pin on the install command line, compared before anything installs.
- MEDIUM: the dry run under sudo extracts a tree as root with no cgroup, timeout, namespace or size cap. Fix: give the root dry run the same confinement as `run`, or limit it to the checkout and pin checks, or drop it from the sudoers rule so shea runs it unprivileged only.
