# Probe archives

A session's scratchpad is deleted when the session ends, but designs, audits and SPECs cite probe sources there by path. Each archive here keeps the text sources and outputs of one session's probes so those citations still resolve.

| archive | session | resolves |
|---|---|---|
| `session-5ac3cc62.tar.xz` | 2026-11-06 to 2026-11-08, the memopts and checker-soundness track | a citation of `/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/<path>` is `<path>` inside the archive |
| `session-294b32ac.tar.xz` | 2026-11-06 to 2026-11-09, the enforcement punch and hole track, the memopts claim (CK32 to CK35, LE36, LE37, SU19, N71, N72, X4 to X6, X9), then the hole builds (E273, E272, E281, E282, E284, E240, E241) and the performance wave (X19/E301, LE45/E299, M17/E305, E265, the compile baseline `cwc/`, the huge-page probe `m16p/`, the build reports `w*-report.md`, the landing patches) | a citation of `.planning/wip-2026-11-07/scratch/<path>`, or of `/tmp/claude-0/-workspace-chirality/294b32ac-ed81-436c-ae2b-3410918ebd27/scratchpad/<path>`, is `<path>` inside the archive; `.planning/wip-2026-11-07/README.md` indexes what each directory holds |
| `clock-TI3-*.prog` | 2026-11-08, session 795d33d3, the clock arc | loose sources cited by `docs/arcs/parts/clock-TI3.md` §2: Euclidean division on every divisor shape, a guarded refined constructor, and the same constructor refused unguarded. Each builds as a root and reports through its exit code |
| `session-795d33d3.tar.xz` | 2026-11-07 to 2026-11-08, scriba, the suite's memory and time triage, the clock arc | a citation of `/tmp/claude-0/-workspace-chirality/795d33d3-e6dd-48ba-a46c-5cbed3409d59/scratchpad/<path>` is `<path>` inside the archive: the window and motion smoke frames, the /proc compiler sampler (`csample.py`), the compile-time probes (`ctime.sh`, `atrev.sh`), the G9 slice probe, the stopped TI3 audit's range probes under `p/`, and the patch hunks staged around other sessions' edits |

Kept: `.chiral`, `.prog`, `.py`, `.sh`, `.txt`, `.out`, `.tsv`, `.awk` and `.patch` files under 100 KB, plus `.log` files under 100 KB since 2026-11-08. Left out: built binaries and compilers, copies of the tree (`lib/`, `prog/`, `tools/`, `docs/`, `records/` inside a scratch archive), fetched research pages (each source an `FD` row leans on is pinned under `.planning/sources/`), and staging copies of tracked files.

Read one file with `tar -xJOf records/probes/session-5ac3cc62.tar.xz ./<path>`.
