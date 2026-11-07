
### GAP-37 no probe splices one build's lowered output onto another build's source, the shape by which a Rocq checker trusted a serialized artifact

- state:    open
- author:   unreviewed
- note:     none
- level:    arc
- about:    the self-host fixpoint compare and what the seal (`E258`) carries; `docs/definitions/bug-classes.md:359` (M.d), `:372` (M.q)
- claim:    M.d: each artifact carries a derivation the trusted core re-checks step by step (`docs/definitions/bug-classes.md:359`). M.q: `ck-prog` runs on every shipping compile, and output is withheld on `tck-err` (`:372`).
- measured: **2026-11-06, unprobed.** Row 26 of `/tmp/claude-0/-workspace-chirality/294b32ac-ed81-436c-ae2b-3410918ebd27/scratchpad/research/REPORT.md`: `rocqchk` trusted a serialized VM bytecode segment, and a proof of `False` passed with no axioms (Rocq `dev/doc/critical-bugs.md#L1307` at `c85a4ab0`). The chirality shape is build X's lowered output spliced onto build Y's source, which a sound pipeline recompiles and refuses. The 2026-11-06 rule probes ranked it first among the shapes they did not run.
- evidence: `/tmp/claude-0/-workspace-chirality/294b32ac-ed81-436c-ae2b-3410918ebd27/scratchpad/research/REPORT.md` row 26; `records/findings.md` FD-152
- checked:  2026-11-06
- owner:    none
- from:     the 2026-11-06 rule probes, unprobed item 1

### GAP-38 no inventory of the content-addressed keys in the checker and the pin tooling, the surface by which F* proved `False` through a hash collision

- state:    open
- author:   unreviewed
- note:     none
- level:    arc
- about:    every equality the checker or the tooling decides by content hash; `tools/xlat/xlat.sh:97`, `:113`
- claim:    An equality by content hash holds only where the two contents are equal. `tools/xlat/xlat.sh:113` decides a pin current by comparing a source's `sha256` with its `.meta` line.
- measured: **2026-11-06, unprobed.** Row 22 of `/tmp/claude-0/-workspace-chirality/294b32ac-ed81-436c-ae2b-3410918ebd27/scratchpad/research/REPORT.md`: MD5 and syntax-hash collisions made distinct terms equal, and F* proved `False` (FStarLang/FStar #4585, #4562). The chirality shape is two distinct terms or sources with equal keys at each content-addressed site. Which sites exist in the checker was not enumerated. The pin tooling's one found here is `sha256` (`tools/xlat/xlat.sh:97`, `:113`).
- evidence: `/tmp/claude-0/-workspace-chirality/294b32ac-ed81-436c-ae2b-3410918ebd27/scratchpad/research/REPORT.md` row 22; `records/findings.md` FD-152; `tools/xlat/xlat.sh:97`, `:113`
- checked:  2026-11-06
- owner:    none
- from:     the 2026-11-06 rule probes, unprobed item 2

### GAP-39 nothing scans the emitted image at every byte offset for `0f 05`, and no built filter denies io_uring

- state:    open
- author:   unreviewed
- note:     none
- level:    arc
- about:    `manifest-offender`, `lib/lowering/compile-emit.chiral:260-264`; `ck-tiprog`, `:353`; `E77` (`docs/elements/ledger.md:200`); `docs/definitions/syscall-map.md:216-218`
- claim:    P1.b: on rung 1 the OS refuses any syscall the permitted set does not name (`docs/definitions/bug-classes.md:275`).
- measured: **2026-11-06, unprobed.** Row 39 of `/tmp/claude-0/-workspace-chirality/294b32ac-ed81-436c-ae2b-3410918ebd27/scratchpad/research/REPORT.md`: the NaCl validator allowed a call through memory that reached an embedded `syscall`. Row 56: io_uring performs file, network and exec work with no per-operation syscall. H8's `manifest-offender` reads the program's `TIFn` list (`compile-emit.chiral:260-264`) and H7's `ck-tiprog` reads the TAL image (`:353`). A grep of `lib/` and `tools/` for a byte-level `0f 05` scan found only the emitter's own comments in `compile-emit.chiral:74-125`. `E77`, the rung-1 seccomp filter, is `design` (`docs/elements/ledger.md:200`), so no built filter denies `io_uring_setup`, `io_uring_enter` or `io_uring_register` (425 to 427, `docs/definitions/syscall-map.md:216-218`).
- evidence: `/tmp/claude-0/-workspace-chirality/294b32ac-ed81-436c-ae2b-3410918ebd27/scratchpad/research/REPORT.md` rows 39 and 56; `records/findings.md` FD-152; `lib/lowering/compile-emit.chiral:260-264`, `:353`; `docs/elements/ledger.md:200`
- checked:  2026-11-06
- owner:    none. `syscall-custody/SC3` (`E77`) is the candidate for the filter
- from:     the 2026-11-06 rule probes, unprobed item 3

### GAP-40 a linear `Fd` live across a call that traps is unprobed, and no rule says a linear value is consumed on every exit

- state:    open
- author:   unreviewed
- note:     none
- level:    arc
- about:    the kernel's quantity check against the run-time trap paths: the divide guard's `ud2`, exit 132
- claim:    A value of a linear type is consumed exactly once.
- measured: **2026-11-06, unprobed.** Row 9 of `/tmp/claude-0/-workspace-chirality/294b32ac-ed81-436c-ae2b-3410918ebd27/scratchpad/research/REPORT.md`: an exception raised before a linear resource's consumer bypasses its release (Tweag, 2020-02-19; Borretti, linear types and exceptions). Division and modulo by zero check and trap at run time with exit 132, `(total)` included (the 2026-11-06 rule probes, E-F15 to E-F17). The chirality shape is an `Fd` held at 1 across a `/` whose divisor is 0, with the handle's close after it. No probe has run it.
- evidence: `/tmp/claude-0/-workspace-chirality/294b32ac-ed81-436c-ae2b-3410918ebd27/scratchpad/research/REPORT.md` row 9; `records/findings.md` FD-152
- checked:  2026-11-06
- owner:    none
- from:     the 2026-11-06 rule probes, unprobed item 4

### GAP-41 no probe sends each refusal fixture through every compile entry, the shape by which F* reported success on one path and failure on another

- state:    open
- author:   unreviewed
- note:     none
- level:    arc
- about:    the compile entries `bin/chirality check`, `compile`, `run` and the batch loader; `docs/definitions/bug-classes.md:373` (M.r)
- claim:    M.r: every compile, run, check and build generation goes through one checked entry (`docs/definitions/bug-classes.md:373`).
- measured: **2026-11-06, unprobed.** Row 23 of `/tmp/claude-0/-workspace-chirality/294b32ac-ed81-436c-ae2b-3410918ebd27/scratchpad/research/REPORT.md`: F* with `--n_cores > 1` reported success on a file that fails single-core (FStarLang/FStar #1538). The chirality shape is every `*_reject_*` fixture through `check`, `compile`, `run` and the batch loader, with the four verdicts compared.
- evidence: `/tmp/claude-0/-workspace-chirality/294b32ac-ed81-436c-ae2b-3410918ebd27/scratchpad/research/REPORT.md` row 23; `records/findings.md` FD-152
- checked:  2026-11-06
- owner:    none
- from:     the 2026-11-06 rule probes, unprobed item 5
