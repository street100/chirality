---
element: E305
slug: arena-huge-pages
title: **The arena's committed pages advised huge**
design: arcs/parts/memory-discipline-M17.md
status: audited
updated: 2026-11-09
---

# E305 SPEC: **The arena's committed pages advised huge**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/memory-discipline-M17.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Code read at `HEAD` `3093d049`, against `bin/chirality-bin` sha256 `c455d4ad…`, 2,060,664 B
(`E265`'s promotion, `c3c88e3b`). `E265` and `E272` changed `lib/` on 2026-11-08 and
2026-11-09; every `lib/` line this SPEC cites was re-read at `3093d049`, and none the design
cites moved. Three probes ran, one at a time, through
`tools/contain/contain.sh -m 1024 -t 600`, kept in the session scratchpad:

- **S1, the compile subject under injection.** The design's `m16p/inject.py` on
  `bin/chirality-bin` compiling `blob-e168.chiral` (the resolved blob of
  `tools/test/samples/e168_cap_thread.prog`, 1,174,910 B, sha256 `4b8414e1c53c33c5…`), 3
  interleaved reps, `control,14`: control 166,033 to 166,053 faults, `ru_maxrss` 665,344 kB;
  `MADV_HUGEPAGE` on each committed chunk 17,303 to 17,526 faults, 665,876 to 666,156 kB;
  peak 662 MB, `oom_kill=0`. Load average 1.76 at the start. Wall clock under `ptrace` is not
  a measurement and is not quoted.
- **S2, byte patterns in today's compiler.** A Python read of `bin/chirality-bin`: one
  `PT_LOAD`; `48 b8 0a 00 00 00 00 00 00 00 0f 05` (syscall 10) once;
  `48 b8 1c 00 00 00 00 00 00 00 0f 05` (syscall 28) zero times; `nb-arena-commit`'s
  `mprotect` call site, `mov rax, 3; mov [rbp-72], rax; mov rdi, [rbp-8]; mov rsi, [rbp-64];
  mov rdx, [rbp-72]; call`, once, at file offset `0x6b0b`. The encoding model §3 and §4
  predict from is the one the shipped bytes carry.
- **S3, the kernel's text.** `mm/huge_memory.c`, `mm/memcontrol.c` and
  `Documentation/admin-guide/mm/transhuge.rst` fetched from the stable tree at `v6.12.109`
  (sha256 prefixes `f8b4eafe31457f0a`, `71194ea09344219f`, `ff0abb800e10c4f7`). Every
  kernel line the design cites at that tag reads as cited. FD-196 (`records/findings.md:5873`)
  now pins the three files at those hashes as KEHUGEMEMC, KEMEMCGC and KETHPRST, with
  `include/linux/huge_mm.h` as KEHUGEMMH, and this SPEC cites the pins.

**This host.** `/sys/kernel/mm/transparent_hugepage/hpage_pmd_size` reads 2097152,
`hugepages-2048kB/enabled` reads `always [inherit] madvise never`, the top-level `enabled`
reads `always [madvise] never`, `defrag` reads `always defer defer+madvise [madvise] never`,
`use_zero_page` reads 1, `khugepaged/max_ptes_none` reads 511.

**Re-read by the SPEC audit** 2026-11-09 at `HEAD` `38b45363`. Nothing under `lib/`, `prog/`,
`bin/`, `tools/bench/` or `tools/contain/` changed since `3093d049`, and every `lib/` line
cited below reads as cited; `docs/elements/ledger.md` gained `E306` and `E307` below `:558`.
`tools/test/run-tests.sh` carries another session's uncommitted edit to its dispatch table, so
step 2 finds its anchor by text (§2, the last row).

**Order.** Independent of `E268` (`docs/elements/ledger.md:521`, `design`): whichever builds
second runs the other's gate (design §5 question 1). Every image moves (§2), so this element
owes the three image pins `E265` re-pinned (§3 steps 1 and 2), and whichever image-moving build lands
second re-records and re-pins over the first from its own candidate, as `E298`'s SPEC states
for its own.

## 1. Deliverable

- **After this runs:** `nb-arena-commit` follows each successful `PROT_RW` `mprotect` with
  `madvise(from, to - from, MADV_HUGEPAGE)` through a new crossing `nb-sys-madvise` (nr 28),
  its result discarded, so on a host whose PMD-size THP mode is `madvise` or `always` a fresh
  arena page faults once per 2 MiB: Phase 105 reads faults per resident 4 KiB page at or below
  1/4 on the ChaCha subject `sA` and on one compile, where today both read about 1.
- **Chosen shape:** Shape C, `MADV_HUGEPAGE` on each committed chunk, faults left lazy
  (`docs/arcs/parts/memory-discipline-M17.md` §5, "Chosen: Shape C").
- **Non-goals:** no populate shape (A, B, D); no change to the entry stub, to `alloc-fixed`,
  to any `Alloc` instance or `Mach` hook; no `crossing-wraps` row, so no program names the
  crossing; no wall-clock gain claimed or gated; no reclaim. Residue in §5.

## 2. What the code forces

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `lib/lowering/tal/sys.chiral:133-164`, `nb-arena-commit` | the `mprotect` at `:146`, the publish at `:159`, a 16-register frame at `:134` | as assumed: `(ti-fn "nb-arena-commit" 4 16`; `(ti-prim 7 (op-sub) 1 0)` at `:144` leaves `to - from` in register 7, `from` is parameter register 0, the success arm opens at `:154` and publishes through `(ti-const 14 -8)` and `nb-put-u64` at `:158-159` | constrains: the call reuses registers 0 and 7, so it is two instructions, a constant and a call, where the design estimated three; the frame grows to 18 for the advice (16) and the discarded result (17) |
| `lib/lowering/tal/sys.chiral:113-116`, `nb-sys-mprotect-t` | the wrapper's three-argument form to copy | `(ti-fn "nb-sys-mprotect" 3 4 (t-seq (ti-sys 3 10 (cons 0 (cons 1 (cons 2 nil)))) (ti-ret 3)))` | agrees |
| `lib/lowering/tal/sys.chiral:2907`, `:2939`, `sys-lib` | the registration table | the list opens at `:2907`; `nb-sys-mprotect-t` is at `:2939`; the list closes at `:2942` with a run of parens | constrains: one `(cons nb-sys-madvise-t` and one closing paren |
| `lib/lowering/tal/target-linux.manifest:27-29` | no row for 28 | `mmap` 9, `mprotect` 10, `munmap` 11 at `:27-29`; no `madvise`; the list closes at `:72`. `ck-sys` (`lib/lowering/tal/sys-check.chiral:33`) looks up the routine that holds a `ti-sys` by name and demands its number, and `emit-elf-m` runs it over the whole image and refuses to emit on a miss (`lib/lowering/compile-emit.chiral:383-385`) | constrains: the manifest row lands in the same step as the wrapper, or `C1` emits nothing. Number 28 is `madvise` at LXSYSTBL64:40 "28	common	madvise			sys_madvise" |
| every image | "every image linking nb-arena-grow moves" (ledger row) | `link-lib` is the `wrap-*` routines and the whole of `sys-lib` (`lib/lowering/tal/sys-linkage.chiral:98-99`), appended to every image without a reachability cut (`lib/lowering/compile-emit.chiral:379`). The compiler's own image carries it | constrains: every emitted image moves, the compiler's included. `C1` is emitted by the old compiler, so its own runtime is the old `sys-lib`, while its emission data is the new one; `C2` carries the new runtime. The first agreement is `C2 == C3` (`docs/definitions/working-discipline.md:34-41`), as for `M11` (`e8607b9a`, `nb-arena-grow`) and `E257` step 2 (`13238271`). `C1` never advises, so no fault reading is taken on `C1` |
| `lib/lowering/tal/crossing-wraps.chiral:13-27` | no row | `mprotect` and `mmap` rows at `:26-27` route program externs; `manifest-offender` scans the object program's own routines only (`lib/lowering/compile-emit.chiral:205-211`, `:261`) | agrees: no row, and no profile needs to list `madvise` |
| `lib/lowering/compile-emit.chiral:60-128`, the entry stub | unchanged | the stub is `entry-stub-v2` at `:60`, 224 bytes (`:138`); its `mprotect` at `:83-89`; it embeds the `call` rel32 and four `48 a3` moffs64 addresses, all of which move when the code grows | constrains: "unchanged" is shown by an empty diff of this file and by the 224 stub bytes of one fixture image agreeing under the base and the candidate outside those five operands |
| `lib/lowering/x64/mach.chiral:559`, `:457`, `:483` | growth reaches `nb-arena-commit` only from `x-fin`'s `arena-grow`; `alloc-fixed` traps | as cited | agrees |
| the x64 encodings the mutants patch | the SPEC finds the byte pattern | `ti-const` is `mov rax, imm64; mov [rbp+slotd], rax` (`lib/lowering/x64/mach.chiral:1714`, the `con` hook, `x-mov-rax-imm` `:111`, `x-store-rax` `:103`, `slotd` `:45`); a call loads its arguments from slots (`x-cal` `:1668`, `x-load-arg` `:137`); a syscall loads its arguments, then `mov rax, nr; syscall` (`x-sys` `:827`). The peephole touches only `rax` and `rcx` reloads (`:1249-1305`). S2 reads this model off the shipped bytes | constrains: the two patterns are fixed in §4, each proved to occur once per image |
| `tools/bench/step-count.py:57-64`, `:70-79` | extend the `--faults` line by `ru_maxrss` and pass the subject's arguments | `spawn` execs `[elf]` with stdin inherited (`:63`); the `--faults` loop prints `minflt min= max= printed=` (`:79`) and refuses a nonzero exit with code 8 (`:77`). Neither subject reads an argument: `sA`'s N is substituted into its source (`tools/bench/crypto-kernel.sh:125-126`), and the compiler reads its blob on fd 0 (`tools/test/judge.sh:54`, `bin/chirality:76`). A shared stdin would be drained by the first of five runs. The image check needs one `PT_LOAD` (`:42-48`); the compiler has one (S2) | constrains: the pass-through the rows need is the subject's input, so the extension is `--stdin FILE`, opened afresh in each child, and argv stays `[elf]`. E282's one caller reads only `min=` and `max=` (`tools/bench/crypto-kernel.sh:384`, `:407-410`), so appended keys keep it working |
| `/sys/kernel/mm/transparent_hugepage/enabled` as the host row's one read | the mode is the top-level file | at 6.12 the PMD size has its own control, `hugepages-<size>kB/enabled`, which may read `inherit` and defaults to it (KETHPRST:108-142, `:142`; the fault's order mask, KEHUGEMMH:301-307; FD-196 §3); this host's reads `[inherit]` | constrains: the front end reads `hpage_pmd_size`, then that size's `enabled`, and the top-level file only on `inherit` or when the per-size file is absent |
| the host rule at `always` | `HOST` at `never` or absent | under `always` the kernel backs every eligible anonymous range huge with no advice (KETHPRST:111-113, the mode that enables THP system wide; KEHUGEMMH:301 per size, `:305` through `inherit`; FD-196 §3), so M-ADVICE and M-NOCALL read as green as the advised build, and no mutant can be caught | constrains: `always` is a host stop too. The design's own rule, "a mutant run that reads `HOST` is inconclusive", carried to the mode that makes every mutant inconclusive. A judged run needs mode `madvise` |
| the F2 blob | "the SPEC picks the blob" | every compile of a program over the prelude peaks near 650 MB: S1 reads 665,344 kB for `e168_cap_thread.prog`, the wall-clock baseline's own fixture (`docs/benchmarks/compile-wall-clock.md:19`), against 650,356 kB for `prose-lint.prog` (design P2). A smaller compile would weigh the fixed faults (stack, binary, the stub's first 2 MiB) against a small resident set and push the ratio up with no defect present | agrees with the design's ratio: F2 compiles `tools/test/samples/e168_cap_thread.prog`, ratio 0.105 after (S1) against the 1/4 bound |
| `tools/test/run-tests.sh:424-425` | Phase 105 free | at `HEAD` `38b45363` the table's `run_phase 100` line is `:425`, after 79 and 95 at `:423-424`; the working tree holds another session's uncommitted edit that adds Phase 46 and moves Phase 81 below 100, so line numbers there are not stable; 101 to 104 are named by `E296`, `E297`, `E262` and `E298`, `E299` and `LE45` SPECs and designs, 106 by `E302`'s, 107 by `E306`'s; a grep of `docs/`, `tools/`, `records/`, `prog/`, `lib/` and `.planning/` for `Phase 105` and `phase 105` at `38b45363` finds this SPEC, the design, the ledger row and the queue's ACK line only | agrees: step 2 inserts its `run_phase` line after the line that reads `run_phase 100`, found by text |

- **Constraints carried into §3:** the manifest row and the wrapper land together; two
  instructions at registers 16 and 17, frame 18; `C2 == C3` is the expected first agreement
  and `C1` is never measured; the three image pins move in step 1; `step-count.py` gains
  `--stdin`; the host read resolves `inherit`, and `always` stops as `never` does; Phase 25's
  base revision names the promoting commit, so it moves in step 2, the first commit after it.
- **The zero contract, at FD-196's lines.** A fresh huge page is zeroed before its PMD is set:
  KEHUGEMEMC:1182 "folio_zero_user(folio, vmf->address);", ordered by KEHUGEMEMC:1185. A read
  fault allocates nothing and maps the shared huge zero page (KEHUGEMEMC:1302, `:1312`;
  KETHPRST:192). A fault that falls back takes the PTE path FD-147 pins (KEMEMORYC:4717). Every
  path a fresh arena byte can take reads zero, and Phase 56 (`E255`) stays the zero row.
- **The cgroup cap, at FD-196's lines, stated plainly.** The fault charges the whole 2 MiB
  folio (KEMEMCGC:4490). If it does not fit, the advised fault first reclaims inside the
  cgroup, since `defrag=madvise` gives it `__GFP_DIRECT_RECLAIM` (KEHUGEMEMC:1267, KEMEMCGC:2216,
  `:2223`), so near `memory.max` a fault can stall in memcg reclaim. It then gets no OOM kill
  at that order (KEMEMCGC:1621), counts `thp_fault_fallback` and `thp_fault_fallback_charge`
  (KEHUGEMEMC:1166-1172) and falls back to a 4 KiB page charged as today. The huge page at the
  cursor that did fit is charged up to 2 MiB less 4 KiB ahead of its touch. **A run whose peak
  today is within 2 MiB of its cgroup's `memory.max` can be killed after this element**, by a
  later 4 KiB charge that no longer fits; every other run is killed, if at all, at the same
  touch as today. The kill is a SIGKILL, so `nb-arena-fail`'s codes 1 and 2 cannot report it,
  and none is added. **Who owns it:** whoever sets the cap. The tree's caps are
  `bin/chirality:43` (`CHIRALITY_CONTAIN_MB`, 1024 MB by default) and `contain.sh`'s own default
  of 3072 MB (`tools/contain/contain.sh:90`); the report is `contain.sh`'s `oom_kill` line and
  exit 137 (`:140-144`). The measured subjects peak at 666 MB and 565 MB, so neither cap is
  within 2 MiB of a peak today. The statement goes into the build's `MD` row as a named limit
  (§5).
- **Refusals:** none.

## 3. Change plan (ordered, commit-sized)

### Step 0: lock, worktree, base, host

- **Lock.** This step promotes `bin/chirality-bin`. Before the generation build, append
  `LOCK bin/chirality-bin: <session> for E305 from <commit>` to `.planning/DISPATCH-QUEUE.md`
  under the promotion handshake, after a `NEXT` line if another lane holds it; after the
  landing commit, `RELEASE bin/chirality-bin: <session>, E305 at <commit> (binary <sha8>, <bytes> B)`.
- **Worktree.** `git worktree add` of `HEAD` under `/workspace/wt-<session>/w305`; every
  build and probe runs there. No stash.
- **Base is its own fixpoint.** In the worktree, resolve `prog/compiler.prog` with
  `chirality_blob_file "lib:prog"`, build `C0` from it with `bin/chirality-bin` under
  `(ulimit -s unlimited; …)`, `[ -s C0 ]`, and `cmp C0 bin/chirality-bin` must be identical.
  If it differs, an unpromoted change sits in the tree: stop and report. Keep a copy of the
  base binary as `base-bin` for §3 step 2's record.
- **Host precondition.** Record `hpage_pmd_size`, `hugepages-<kB>kB/enabled`, the top-level
  `enabled`, `defrag`, `use_zero_page` and `khugepaged/max_ptes_none`. The resolved mode must be `madvise` for Phase 105
  to judge; at `never`, `always` or absent the element cannot be shown built on that host, and
  the run stops with the reading.
- **Baseline.** One suite through the `gate-check` skill, its baseline saved, under the
  `SUITE:` sign. Record S2's counts on `base-bin`: syscall-28 pattern 0, advice pattern 0,
  the `mprotect` call-site pattern 1.

### Step 1: the crossing, the advice, the build

- **Target:** `lib/lowering/tal/sys.chiral` at `nb-sys-mprotect-t`, `nb-arena-commit-t` and
  `sys-lib`; `lib/lowering/tal/target-linux.manifest`.
- **Change:**
  1. After `nb-sys-mprotect-t` (`:113-116`), a comment of two lines (madvise(addr, length,
     advice) -> 0 or -errno, nr 28, rdi rsi rdx; one caller, `nb-arena-commit`, with advice 14;
     no `crossing-wraps` row) and
     `(def nb-sys-madvise-t TIFn (ti-fn "nb-sys-madvise" 3 4 (t-seq (ti-sys 3 28 (cons 0 (cons 1 (cons 2 nil)))) (ti-ret 3))))`.
  2. In `nb-arena-commit-t`, `4 16` becomes `4 18`; at the head of the success arm, ahead of
     `(t-seq (ti-const 14 -8)` at `:158`:
     `(t-seq (ti-const 16 14)` (`MADV_HUGEPAGE`) and
     `(t-seq (ti-call 17 "nb-sys-madvise" (cons 0 (cons 7 (cons 16 nil))))` (result discarded),
     with two closing parens added to that arm. The header comment at `:125-132` gains one
     sentence: the chunk is advised huge after it commits, the result is advice and is not read.
  3. `(cons nb-sys-madvise-t` after `(cons nb-sys-mprotect-t` at `:2939`, one paren added at
     `:2942`.
  4. In the manifest, after the `mprotect` row at `:28`:
     `(cons (sys-row "nb-sys-madvise"      28)   ; E305: MADV_HUGEPAGE on each arena commit (LXSYSTBL64:40); the gain needs THP enabled at always or madvise, never gives 4 KiB faults`,
     one paren added at `:72`.
- **Build.** The rule in `docs/definitions/working-discipline.md:15-50`, from the worktree's
  blob. Expected: `C1 != C2` (the runtime `C1` carries is the old `sys-lib`), `C2 == C3`;
  stop at `C4`. Record each size and the first differing char of `C1` against `C2`. Promote
  `C2`.
- **Checks on the candidate, before promotion:**
  - the syscall-28 pattern and the advice pattern of §4 occur once each in `C2` and once each
    in an `sA` ELF that `C2` emits; the `mprotect` call-site pattern still once;
  - `git diff` of `lib/lowering/compile-emit.chiral` empty, and the 224 stub bytes of the
    `q_no_buffer` fixture image under `base-bin` and `C2` agree outside the `call` rel32 (stub
    offsets 154-157) and the four 8-byte operands after each `48 a3`;
  - `tools/bench/step-count.py <sA ELF> --faults 5` (today's form) under `base-bin`'s and
    `C2`'s `sA` ELFs: faults near 141,150 and near 920 (design P3);
  - the `thp_fault_alloc` delta in `/proc/vmstat` around one run of Phase 56's subject that
    holds Z6, recorded: the 8 MiB need-arm commit contains whole aligned 2 MiB blocks, so a
    write into one allocates a huge page; a read of an unwritten advised page maps the huge
    zero page (KETHPRST:192-193, KEHUGEMEMC:1312), which reads zero and counts no
    `thp_fault_alloc`. A measurement, not a row.
- **Re-pins in the same commit,** two of the three `E265` moved: Phase 58's corpus re-recorded
  (`tools/test/effect-row.sh --record`, `tools/test/samples/e39/corpus.tsv`); Phase 61's `Q`
  re-pinned at `prog/gate-region-buffer.chiral:331` to the candidate's `q_no_buffer` ELF.
  The third, Phase 25's base revision, names the commit that holds the promoted binary, whose
  hash exists only once this step lands, so it moves in step 2 (as `E265` step 2, `03b22f6a`,
  and `E257` step 3, `155fc89b`, each did after its promoting commit).
- **After promotion:** Phase 56 green and unchanged. `E268` at `design`: no grid to re-run; if
  it has built by then, run its phase. The candidate suite equals the step 0 baseline except
  Phase 25's R6, which compares the fixture's image under `c3c88e3b`'s binary against the
  candidate's and reads red for this change alone, R1 to R5 ok: record that reading, as the
  `⚑` note at `tools/test/apply-word.sh`'s end records `E265`'s.
- **Size:** `sys.chiral` about 12 lines, the manifest 2; two re-pins. S.

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same blob until two
> consecutive agree, a non-empty check before every `cmp`, a stop at `C4`. A comment-only
> edit counts.

### Step 2: the gate, the instrument, the record

- **Target:** `tools/bench/step-count.py`; `tools/test/arena-huge.sh` (new);
  `prog/gate-arena-huge.chiral` (new); `tools/test/samples/e305/` (new);
  `tools/test/run-tests.sh`; `tools/test/apply-word.sh`;
  `docs/benchmarks/crypto-kernel-allocation.md`; `docs/benchmarks/compile-wall-clock.md`.
- **Build rule.** `prog/gate-arena-huge.chiral` is a judge that `prog/compiler.prog` does not
  import: the compiler's blob before and after the step is byte-identical by `cmp`, so no
  generation is built. A blob that differs puts the step under the rule.
- **Change:**
  0. **Phase 25's base.** `BASE_REV`'s default at `tools/test/apply-word.sh:147`, and the
     comment naming it at `:40`, move from `c3c88e3b` to step 1's commit, the one holding the
     promoted binary; a `⚑` note appended at that file's end in the form of its predecessors
     (the fixture's two sizes and first differing char, R6 red only for this change before the
     move). Phase 25 green after it.
  1. `step-count.py`: `--stdin FILE`, opened and `dup2`'d onto fd 0 in each child in `spawn`
     (`:57-64`); the `--faults` line (`:79`) gains, after `printed=`, `maxrss_min=`,
     `maxrss_max=` from `ru.ru_maxrss` (`:76`), and `wall_med=`, `user_med=`, `sys_med=`
     (monotonic time around each spawn, `ru_utime`, `ru_stime`); the usage lines at `:5` and
     `:38` name both. About 10 lines. `crypto-kernel.sh`'s trace mode runs unchanged.
  2. `tools/test/samples/e305/sA.prog`: the subject `crypto-kernel.sh` generates at `:75-80`,
     substituted at N = 100,000 by its `build` (`:125-126`); its sha256 in the front end's
     header. Host fixtures, each a directory standing in for the sysfs root:
     `thp-never/` (`enabled` reading `always madvise [never]`, no per-size file),
     `thp-inherit-never/` (`hpage_pmd_size` 2097152, `hugepages-2048kB/enabled` reading
     `always [inherit] madvise never`, `enabled` reading `always madvise [never]`),
     `thp-always/` (`enabled` reading `[always] madvise never`).
  3. `tools/test/arena-huge.sh`, the front end, on Phase 61's layout
     (`tools/test/region-buffer.sh`, `CC` chosen as its `:33-34`), about 110 lines:
     - **host:** the root is `AH_THP_ROOT`, default `/sys/kernel/mm/transparent_hugepage`;
       the PMD size from `hpage_pmd_size` (absent: 2048 kB); the mode is the bracketed token
       of `hugepages-<kB>kB/enabled`, or of `enabled` when that reads `inherit` or is absent;
       `absent` when neither exists. Prints `H mode=<m>`, then `H defrag=<d>` and
       `H max_ptes_none=<n>`, recorded and not judged. The F and M runs below run only at
       `madvise`.
     - **subjects:** `sA` compiled from the fixture by `CC` (the blob piped in as
       `judge_build` does, `tools/test/judge.sh:51-58`); a copy of `CC`; the blob of
       `tools/test/samples/e168_cap_thread.prog` from `chirality_blob_file "lib:prog"`.
     - **patterns:** `LC_ALL=C grep -obUaP` over the `sA` ELF and the compiler copy for the
       two patterns of §4; prints `U <image> <pattern> count=<n>`. Mutant copies are made by
       a one-byte `dd conv=notrunc` at the match offset plus 2, and both patterns are counted
       again on each copy, printed `UM <mutant> <image> <pattern> count=<n>`.
     - **runs:** for each of base, M-ADVICE, M-NOCALL, and each of F1 (the `sA` ELF) and F2
       (the compiler copy with `--stdin` the blob): read `thp_fault_fallback`,
       `thp_fault_fallback_charge` and `compact_stall` from `/proc/vmstat`, run
       `(ulimit -s unlimited; python3 -I tools/bench/step-count.py <elf> --faults 5 [--stdin <blob>])`,
       read them again; prints
       `F <row> <variant> minflt_max=<n> maxrss_min=<kB> fallback=<d> fallback_charge=<d> stall=<d>`.
       The judge reads `fallback` for the host rule and names `fallback_charge` in the `HOST`
       line (the charge share against the fragmentation share, FD-196 §2); `stall` is printed
       and not judged.
     - **M-HOST:** the host reading repeated with `AH_THP_ROOT` at each fixture; prints
       `MH <fixture> mode=<m>`.
     - the lines go to the judge, built by `judge_build`; the judge's exit is the phase's.
  4. `prog/gate-arena-huge.chiral`, the native judge, on `prog/gate-region-buffer.chiral`'s
     pattern, about 150 lines. The rows are §4's. A host stop prints the
     `HOST: not run for a host reason: ` line `lib/evidence/host-stop.chiral` prints and
     exits 99 (`tools/test/judge.sh:26-35`, `:60-70`); any failed row exits 1; else 0.
  5. `tools/test/run-tests.sh`, after the line that reads `run_phase 100` (`:425` at
     `38b45363`; found by text, since the table is being edited in the working tree):
     `run_phase 105 "the arena's committed pages advised huge (E305)" arena-huge.sh`.
  6. **The record,** run outside the suite, one job at a time under `contain.sh`, after the
     phase is green. Nine interleaved reps of `base-bin` against the promoted binary, each
     rep one `--faults 1` call per variant: `sA` (each compiler's own `sA` ELF) and one
     compile (each compiler on the `e168` blob through `--stdin`). Per variant: faults,
     `ru_maxrss`, wall, user and sys medians; per set: load average before and after, the
     host's six THP readings, and the `/proc/vmstat` deltas of `thp_fault_alloc`,
     `thp_fault_fallback`, `thp_fault_fallback_charge` and `compact_stall`. `compact_stall`
     beside the sys median is the reading that would show Go's 61718 stall here (§5). Then the promoted binary's self-build wall
     clock over nine runs. The expectation is the design's null: medians within noise
     (design P2 and P3: compile 3.122 against 3.124 s, `sA` 0.772 against 0.765 s), `sA`'s
     sys bimodal on this VM, bare metal unmeasured. Appended to
     `docs/benchmarks/crypto-kernel-allocation.md` as a new last section after §4 (the
     file is cited by line), with one sentence that §4's "every fresh arena page faults
     once" and `crypto-kernel.sh` trace mode's `pages` column describe the pre-E305
     arena; the self-build figure appended to `docs/benchmarks/compile-wall-clock.md` beside
     its 2.556 s median.
- **Size:** Phase 25's base and its note, step-count 10 lines, front end 115, judge 150,
  fixtures 4 files, one `run_phase` line, two record sections. M.

## 4. Conformance gate

- **Named phase:** Phase 105, `tools/test/arena-huge.sh` with `prog/gate-arena-huge.chiral`.
  A native judge and a shell front end (`records/author-calls.md:546`, `:547`); every row has
  a run mutant (`:549`).
- **The patterns,** each proved to occur exactly once in each image by rows U1 to U4:
  - **P-NR**, the syscall in `nb-sys-madvise`: `48 b8 1c 00 00 00 00 00 00 00 0f 05`.
    M-NOCALL rewrites byte 2, `1c` to `27`: `getpid`, the madvise dropped.
  - **P-ADVICE**, the advice and its call in `nb-arena-commit`:
    `48 b8 0e 00 00 00 00 00 00 00 48 89 85 78 ff ff ff 48 8b bd f8 ff ff ff 48 8b b5 c0 ff ff ff 48 8b 95 78 ff ff ff e8`
    (`mov rax, 14; mov [rbp-136], rax; mov rdi, [rbp-8]; mov rsi, [rbp-64]; mov rdx, [rbp-136]; call`).
    M-ADVICE rewrites byte 2, `0e` to `00`: `MADV_NORMAL`, the flag wrong. S2 found today's
    analogue for the `mprotect` call once at `0x6b0b`.
- **Rows, 14:**

| row | reads | ok when |
|---|---|---|
| H | the resolved mode | `madvise`; `never`, `always` or `absent` is a host stop: the phase prints `HOST` with the mode and no pass. `defrag` and `max_ptes_none` are printed beside it and not judged |
| U1 to U4 | P-NR and P-ADVICE in the `sA` ELF and in the compiler copy | `count=1` each |
| F1 | `sA` at N = 100,000, five untraced runs | `16 × minflt_max ≤ maxrss_min`, faults per resident 4 KiB page at or below 1/4; a nonzero `fallback` makes the row `HOST` with the delta and its `fallback_charge` share, never green; `stall` printed, not judged |
| F2 | the compiler compiling the `e168` blob, five runs | as F1 |
| M-ADVICE·F1, M-ADVICE·F2, M-NOCALL·F1, M-NOCALL·F2 | the `UM` counts and the F reading on the patched image | the patch landed (the mutant's own pattern `count=0`, the other `count=1`, so the U rows' reader reads red on the copy), and caught when `16 × minflt_max > maxrss_min`; a mutant reading at or below 1/4 survived and fails the phase |
| MH1 to MH3 | `thp-never`, `thp-inherit-never`, `thp-always` | each resolves to a stopping mode and the judge's host rule gives `HOST` for it; MH2 catches a front end that reads only the top-level file or ignores `inherit` |

- **Baseline:** Phase 105 does not exist. Its F rows at `HEAD` would read 166,034 faults
  against 665,344 kB, ratio 0.998, on F2 (S1 control), and 141,146 to 141,163 against
  563,968 kB, ratio 1.001, on F1 (design P3): both red.
- **Expected:** on this host, mode `madvise`: F2 about 17,500 against 666,000 kB, ratio
  0.105 (S1); F1 about 920 against 565,260 kB, ratio 0.0065 (design P3); U1 to U4 at 1; all
  four mutants read about 1 and are caught; MH1 to MH3 `HOST`. `Phase 105 14/0`. Phase 56
  green and unchanged. Measured, not gated: §3 step 2's record.
- **Mutant:** M-ADVICE and M-NOCALL are run on F1 and F2 each, by byte patches of the built
  images, so neither needs a compiler build. M-ADVICE breaks the flag and M-NOCALL drops
  the call; MH1 to MH3 break the host. A mutant run that stops on the host is inconclusive
  and is not counted as caught. Predicted red sets, read on the patched copies:
  M-ADVICE, U on P-ADVICE in both images (`count=0`) and F1, F2; M-NOCALL, U on P-NR in both
  images (`count=0`) and F1, F2; MH1 to MH3, H alone, as `HOST`. A mutant whose red set
  differs from its prediction fails the phase.
- **Done when:** on a host whose PMD-size THP mode resolves to `madvise`, Phase 105 prints
  14/0 with every mutant caught, Phase 56 is green, Phase 25 is green on its moved base, and
  the suite equals the step 0 baseline plus Phase 105.

## 5. Residue and links

- **Prior art.** FD-147 (`records/findings.md:4905`) pins `madvise(2)` (KEMADVISE2:308-346,
  `:384-390`), `mmap(2)` (KEMMAP2:175, `:376-387`) and `mm/memory.c` at `v6.12.109`
  (KEMEMORYC), whose `:4717` "folio_zero_user(folio, vmf->address);" zeroes a large folio on
  the PTE path and whose `:5988-5991` count a fault taken for populate as `min_flt`, which is
  the design's §7 item 4. FD-196 (`records/findings.md:5873`), landed 2026-11-09 with
  fourteen pins, carries the rest, and §2's zero and cap statements rest on it.
  - **The kernel promises no time.** It documents one fault per 2 MiB, which it calls "almost
    completely irrelevant" (KETHPRST:24-30), and TLB reach (`:36`). This element gates the
    fault count, leaves the TLB unmeasured, and claims no wall-clock gain.
  - **The JVM** ships `UseTransparentHugePages` off by default for "known performance issues"
    and discards `madvise`'s result (JDKGLBLNX21:50-51, JDKOSLNX21:2826-2828, `:3745-3746`);
    the discarded result is this element's choice too (design §5 question 4).
  - **Go's retreat is this shape.** Go 1.21.0 advised all new heap memory on growth; 1.21.1
    removed it after advised faults under `defrag=madvise` stalled 100+ ms in direct reclaim
    on a fragmented host (GOI61718:184, GOI61718C:877, `:1159`). The design's 63335 is the
    `MADV_COLLAPSE` backport of 63334 (FD-196 bearing). This VM showed no such stall
    (design P2, `compact_stall` 0), and the answer here is to watch for it: Phase 105 prints
    `compact_stall` per run and `defrag` beside the host row, the step 2 record carries the
    `compact_stall` delta beside each sys and wall median, and nothing promises a time gain, so
    a stall shows as a measurement and moves no verdict. Go's second retreat, khugepaged
    refilling memory the heap returned under `max_ptes_none` 511 (GOI64332C:2007, `:454`),
    needs memory given back; this arena never frees (`records/author-calls.md:749` open), and
    a range that fell back to 4 KiB pages, the one place khugepaged could fill, turns its F row
    `HOST`.
  - **Not settled in FD-196,** and not leaned on here: the 2 MiB alignment of the anonymous
    reserve (design §7 item 5; measured aligned on every run, unpinned), `MAX_RECLAIM_RETRIES`,
    and free page reporting as the cause of `sA`'s split (design §7 item 6), which stays a
    hypothesis.
- **Deliberately unbuilt:**
  - the populate shapes A, B and D, measured worse (design §5); no home, rejected;
  - the reclaim half of row D6 (`docs/benchmarks/OPT-CANDIDATES-2026-09.md:378`), the open
    call at `records/author-calls.md:749`;
  - advising the stub's first 256 KiB (design question 6) and rounding the need arm to
    2 MiB (question 7), not taken;
  - a measurement on bare metal (shredtower, no free page reporting), owed beside the
    record's section in `docs/benchmarks/crypto-kernel-allocation.md`;
  - the refresh of `records/probes/session-294b32ac.tar.xz` to carry `m16p/` and this run's
    probes, owed before the scratchpad goes (design header).
- **Owed on the way out, by the build:** the catalog row's prior-art cell
  (`docs/elements/catalog.md`, `E305`) brought to FD-196: Go's issues 61718 and 64332, pinned,
  in place of "63335, 64332; unpinned, owed to an FD row";
  `docs/elements/ledger.md:558` `design` to `built`,
  its check line naming 14 rows and `C2 == C3`; the roster row at
  `docs/arcs/memory-discipline-arc.md:239` to `built`, its text brought to the advice shape
  (it still reads "populated" and cites `sys.chiral:125-165`); a row in the table of
  `docs/definitions/status-ledger.md` beside `E265`'s at `:215`; a new `MD` row appended at
  the end of `records/memory-discipline.md` with the claim (faults per resident page at or
  below 1/4) beside the measured F1 and F2 figures and the null wall clock, and the cgroup
  limit of §2 named in it (a run within 2 MiB of `memory.max` can now be killed; the cap's
  setter owns it); the RELEASE line.
- **Follow-on:** `E268` (the allocation grid) runs this element's Phase 105 if it builds
  second.
- **Related:** [[arcs/parts/memory-discipline-M17]], [[arcs/memory-discipline-arc]],
  `docs/elements/specs/E255-zero-contract-pinned-SPEC.md`,
  `docs/elements/specs/E90-arena-grow-crossing-SPEC.md`,
  `docs/elements/specs/E268-allocation-grid-every-alloc-instance-SPEC.md`,
  [[working-discipline]].
