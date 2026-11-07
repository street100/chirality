# Probe archives

A session's scratchpad is deleted when the session ends, but designs, audits and SPECs cite probe sources there by path. Each archive here keeps the text sources and outputs of one session's probes so those citations still resolve.

| archive | session | resolves |
|---|---|---|
| `session-5ac3cc62.tar.xz` | 2026-11-06 to 2026-11-07, the memopts and checker-soundness track | a citation of `/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/<path>` is `<path>` inside the archive |

Kept: `.chiral`, `.prog`, `.py`, `.sh`, `.txt`, `.out`, `.tsv`, `.awk` and `.patch` files under 100 KB, 2,584 files. Left out: built binaries and compilers, copies of the tree (`lib/`, `prog/`, `tools/`, `docs/`, `records/` inside a scratch archive), fetched research pages (each source an `FD` row leans on is pinned under `.planning/sources/`), and staging copies of tracked files.

Read one file with `tar -xJOf records/probes/session-5ac3cc62.tar.xz ./<path>`.
