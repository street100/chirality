---
element: E255
slug: zero-contract-pinned
title: **The zero contract pinned**
design: arcs/parts/memory-discipline-M10.md
status: audited
updated: 2026-10-31
---

# E255 SPEC: **The zero contract pinned**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/memory-discipline-M10.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Read against the tree at `bfdac7d0`, whose `bin/chirality-bin` is `M11`'s promotion,
1,548,664 B, sha256 `6bdc4d38…`. Every run below is a scratch copy of `bin/`, `lib/`,
`prog/` and `tools/`, with the sources of §3 in place and nothing else changed.

## 1. Deliverable

- **After this runs:** `tools/test/run-tests.sh` runs phase 56, in which a hand-TAL
  subject emitted under `alloc-growing` reads zero on seven rows, a second subject
  reads zero in the cells `nb-sa-un-pack` and the poll fills return, `alloc-fixed`
  holds the four rows inside its commit, and seven mutants each read an exact status;
  and the contract is stated on both arms that allocate a byte cell.
- **Chosen shape:** Shape A, a hand-TAL subject emitted under the policy
  (`docs/arcs/parts/memory-discipline-M10.md:199-202`), with a policy selected by a
  scratch overlay of `lib/memory/alloc-growing.chiral` until `E85` selects one (`:251`).
- **The compiler does not move.** The three comment edits of step 2 leave its bytes
  alone: `C1`, built from a blob holding them, equals `bin/chirality-bin` and equals
  `C2`, measured. Nothing is promoted, and `tools/test/apply-word.sh:147`'s pin of R6 at
  `e8607b9a` stays.
- **Non-goals:** a release policy, a surface route to a fresh cell, `alloc-fixed`
  selected by a program, and any repair. `M11` carried the growth repair. §5 names
  each home.

## 2. What the code forces

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `lib/lowering/tal/sys.chiral:190-196`, the need arm | the repair lands first, and Z6 reads exit 2 until it does (`docs/arcs/parts/memory-discipline-M10.md:218`, `:260-261`) | landed as `M11`. The arm rounds at `:191-194` and hands `r13` to `nb-arena-commit` at `:195`. The design's "today's tree, exit 2" row names a tree that is gone | constrains: mutant M-UNROUND rebuilds that tree, step 1 |
| `M11`'s surface form for Z6 | Z6 is a hand-TAL 8 MiB cell | `brepeat (pack-u32 2) 2048` after `(brepeat (pack-u32 1) 150000)` gives 192, and 2 on the prior compiler. With the doubling arm rewritten to exit 99, it exits 99, so it does reach a second growth, on that arm. The 8-cell form exits 224 under that rewrite, so it does not. M-UNROUND's compiler gives 2 on both | agrees with the design: Z6 stays hand-TAL. The surface form reads `blen` alone, so it says nothing of unwritten bytes, and M-UNROUND convicts Z6 at the same exit 2 |
| Z5 and Z6 in the subject | the need arm, then the growth after it | the subject exits 88 when the need arm is rewritten to exit 88, and 99 when the doubling arm is rewritten to exit 99, so Z4 reaches one arm and Z5 the other. Z6 takes the need arm again, by the test at `sys.chiral:187` and measured: with the doubling arm's ceiling lowered to 1.5 MiB past the base, the subject exits 0, and exits 1 when Z6 asks 1 MiB, which that arm serves. Under M-UNROUND the subject exits 0 when Z6 allocates nothing, so Z6's cell is the allocation that dies | agrees |
| `lib/lowering/x64/mach.chiral:649-655`, `:691` | the comment sits on `x-bnw` and is restated to cover `x-gbnw` | so it reads. The file is double-spaced there, and the text of step 2 holds seven lines, so `:657`, `:691` and every citation below them stay | agrees |
| `lib/memory/alloc.chiral:6-8` | not named by the mint packet | `:6` reads "no gate compiles it", which this gate makes false | constrains: a third comment edit, step 2 |
| `lib/lowering/x64/emit.chiral:9-15` | an overlay of `memory/alloc-growing` selects the policy | all three entries name `alloc-growing`, so an overlay's `def` keeps that name. The real `alloc-fixed` needs its `def` renamed, by the phase | agrees |
| `tools/test/judge.sh:35-39` | "a generator root" holding both subjects | three subjects and one `compile-main` per blob. `judge_blob` already appends the alias naming an entry, under `JB_LIB`. So `prog/zero-subject.chiral` is a raw entry module with three entries and no `(def compile-main`, `tools/test/run-tests.sh:175` does not sweep it, and the compile-only count stays 96 | constrains: three named entries |
| `lib/evidence/gate-judge.chiral:143-144`, `:182` | `alloc-fixed` over all rows reads 132 | 132 is a shell's reading. Under `gj-run` the arm is `gj-signaled 4`, shown "killed by signal 4", from the `ud2` in `x-trap` at `mach.chiral:461` | constrains: row F2 |
| `lib/lowering/tal/sys.chiral:139`, `:151` | exits below 128 cannot read as a trap (`docs/arcs/parts/memory-discipline-M10.md:165`) | `nb-arena-fail` exits 1 and 2, which are Z1's and Z2's bits. A failed growth still reddens the phase, under a misleading name. A status above the bitset is the other way round: a subject exiting 128 with `cons` exiting 8 printed all ten rows `ok`, because `(% (/ code bit) 2)` reads each named bit clear | constrains: step 1's judge prints the whole status on a failing row and fails every row on a status no bit names, and M-UNROUND's pin reads `[Z2]` beside a header line saying why |
| `docs/definitions/testing-floors.md:289` | four mutants prove the gate (`docs/arcs/parts/memory-discipline-M10.md:243`) | they touch only `alloc-growing`'s overlay, so nothing falsifies F1 or F2 | constrains: M-FIXED-FILL and M-FIXED-GROW, step 1 |
| `prog/gate-registration.chiral:851-853` | "a phase script" | `rg-seed` refuses a shell entry outside it, so the script must be a judge front end, one holding a `judge_build` call | agrees: `tools/test/registration.sh` on a scratch tree carrying these files and the line printed 25 passed, 0 failed |
| the subject's stack | `ulimit -s unlimited`, by the tree's habit | `zs-scan` over 8 MiB exits 0 under an 8 MiB stack limit, in 0.03 s, and the largest peak among the subjects run is 12,544 KiB | agrees: the subject needs no limit. The builds keep theirs |
| `lib/lowering/tal/sys.chiral`, the design's citations | `nb-sa-un-pack` `:968`, `nb-pollfd3-fill` `:366`, `nb-pollfd-fill` `:310`, `nb-signal` `:636` | `M11` moved them to `:974`, `:372`, `:316`, `:642`. The design stays as audited, and this file cites the live lines | agrees |

**Re-measured on the promoted compiler.** The design's rows hold, each a real build
under `judge_blob`, by the sources in §3:

| policy | full | consumers | inside |
|---|---|---|---|
| `alloc-growing` | 0 | 0 | |
| M-FILL | 127 | 7 | |
| M-PAST | 56 | 0 | |
| M-REWIND | 76 | 0 | |
| M-REWIND-ZERO | 64 | 0 | |
| M-UNROUND | 2 | 0 | |
| `alloc-fixed` | signal 4 | not a row | 0 |
| M-FIXED-FILL | signal 4 | | 71 |
| M-FIXED-GROW | 0 | | 0 |

**The phase number is 56.** `tools/test/run-tests.sh:349-352` makes that file the only
authority and gives a gate the first number colliding with nothing. Its lines hold 3-6,
13-20, 24-33, 36-38, 41-46 and 50, with 46 another lane's uncommitted line at `:401`.
Phases 1, 2 and 7 are inline, and `:351` keeps 8-12 and 21-23 owed. The specs hold the rest:
34 and 35 (`:392`), 39 (`E206 SPEC:133`), 40 (`E207 SPEC:89`), 47
(`E245 SPEC:293`), 48 (`E244 SPEC:112`), 49 (`E247 SPEC:148`), 51 (`E250 SPEC:219`), 52
(`E251 SPEC:162`), 53 (`E252 SPEC:157`), 54 (`E253 SPEC:191`), 55 (`E254 SPEC:89`). A grep
of `docs/`, `tools/`, `.planning/` and `records/` finds no claim on 56.

**Prior art.** No new fork. `docs/arcs/parts/memory-discipline-M10.md:143-158` states the
survey: FD-90 at `records/findings.md:3520` pins in-place reuse and says nothing of a
reused cell's unwritten bytes. A grep of `records/findings.md` at this stage for
`mprotect(2)`, `mmap(2)`, `zero-fill`, `zero-init`, `needzero`, `MALLOC_PERTURB`, `junk
fill` and `anonymous mapping` finds none. `MAP_ANONYMOUS` has one hit, `:3671`, a vDSO's
allocation flags on the fork question, which pins nothing here. FD-145, landed after this
read, holds the one `zero-fill` hit, `:4799`: its section 7 at `:4786` finds no fixed-arity
reuse handing back an unwritten field, and Go the one reset keeping a zero contract, through
the kernel. That is `M2`'s and `M3`'s precedent. It pins `MADV_DONTNEED`, so it pays none of the
pins below.

**Owed, and what rests on it.** A research run is queued for Linux `mmap(2)` and
`mprotect(2)`. Nothing was fetched here. No step waits on it, because every row is a
measurement and no want is read from a man page.

| rests on the owed pin | pin | until it returns |
|---|---|---|
| the statement's "fresh anonymous pages" read as zero, step 2, and the base case of Z1, Z2, Z4, Z5 and Z6 | `mmap(2)` on `MAP_ANONYMOUS` | measured here, unpinned |
| a page committed by growth keeping its zeros, Z4, Z5 and Z6 | `mprotect(2)` leaving contents alone | measured here, unpinned |
| M-UNROUND's exit 2 read as `EINVAL` | `mprotect(2)`'s address rule | inferred, since `strace` is absent. The row pins the status, from `sys.chiral:151`, and no errno |
| the catalog's "pin owed" (`docs/elements/catalog.md:686`) | both | stays. The `FD` id replaces it when the run returns. A pin contradicting a row is a `revisit` on this element |

- **Refusals:** none.

## 3. Change plan (ordered, commit-sized)

### Step 1: the gate, phase 56
- **Target:** new `prog/zero-subject.chiral`, `prog/gate-zero-contract.chiral`,
  `tools/test/zero-contract.sh`, `tools/test/samples/e255/alloc-fill.chiral`,
  `alloc-past.chiral`, `alloc-rewind.chiral`, `alloc-rewind-zero.chiral`; and in
  `tools/test/run-tests.sh` the line
  `run_phase 56 "the zero contract pinned (E255)"   zero-contract.sh`, after the
  highest phase line present (`run_phase 50`, `:402` in the tree as read). Phase 46's
  line at `:401` is another lane's and uncommitted, so a pathspec commit of this file
  carries it. The orchestrator settles that order.
- **Change:** the text below. Nothing here touches `lib/`, so step 1 owes no generation.
- **Size:** L. 107, 17, 23, 23 and 30 lines for the texts below, 131 for the judge and 94
  for the front end in the scratch build, 425 in all against the mint packet's estimate of
  280 (`docs/arcs/parts/memory-discipline-M10.md:267`). The judge, at about 60 there, is 71 of
  the difference, the overlays 53 against 7 to 11 lines each, and the generator 17. The two
  M-FIXED mutants cost about 20 lines of it, and they add no overlay.

**The generator, `prog/zero-subject.chiral`.** Run as written.

```
; zero-subject -- E255's generator: emits an ELF of hand-written TAL under whatever
; lib/memory/alloc-growing.chiral the blob resolved. A raw entry module with three
; entries, each named as compile-main by tools/test/judge.sh's judge_blob. Each
; writes one ELF to stdout. The subject's exit status is a bitset below 128.
(import "lowering/compile-emit")
(import "ports/stdio")

(def zs-a2 (-> I64 I64 (List I64)) (lam (a b) (cons a (cons b nil))))
(def zs-a3 (-> I64 I64 I64 (List I64)) (lam (a b c) (cons a (zs-a2 b c))))
(def zs-a4 (-> I64 I64 I64 I64 (List I64)) (lam (a b c d) (cons a (zs-a3 b c d))))

; zs-scan(cell, i, end, acc) -> acc OR'd with bytes [i, end) of cell
(def zs-scan TIFn (ti-fn "zs-scan" 4 10
  (t-seq (ti-prim 4 (op-lti) 1 2)
    (ti-tcase 4 false
      (cons (pair (pair 0 nil)
        (t-seq (ti-bget 5 0 1) (t-seq (ti-prim 6 (op-bor) 3 5) (t-seq (ti-const 7 1) (t-seq (ti-prim 8 (op-add) 1 7)
        (t-seq (ti-call 9 "zs-scan" (zs-a4 0 8 2 6)) (ti-ret 9)))))))
      (cons (pair (pair 1 nil) (ti-ret 3)) nil)) none))))

; zs-dirty(cell, i, end) -> cell, bytes [i, end) written 0xA5
(def zs-dirty TIFn (ti-fn "zs-dirty" 3 8
  (t-seq (ti-prim 3 (op-lti) 1 2)
    (ti-tcase 3 false
      (cons (pair (pair 0 nil)
        (t-seq (ti-const 4 165) (t-seq (ti-bput 0 1 4) (t-seq (ti-const 5 1) (t-seq (ti-prim 6 (op-add) 1 5)
        (t-seq (ti-call 7 "zs-dirty" (zs-a3 0 6 2)) (ti-ret 7)))))))
      (cons (pair (pair 1 nil) (ti-ret 0)) nil)) none))))

; zs-nz(v, bit) -> 0 when v is 0, else bit
(def zs-nz TIFn (ti-fn "zs-nz" 2 5
  (t-seq (ti-const 2 0) (t-seq (ti-prim 3 (op-eqi) 0 2)
    (ti-tcase 3 false
      (cons (pair (pair 0 nil) (ti-ret 2))
      (cons (pair (pair 1 nil) (ti-ret 1)) nil)) none)))))

; zs-many(k, one) -> the last of k fresh 4,096-byte cells
(def zs-many TIFn (ti-fn "zs-many" 2 8
  (t-seq (ti-const 2 4096) (t-seq (ti-bnew 3 2) (t-seq (ti-const 4 1) (t-seq (ti-prim 5 (op-lei) 0 4)
    (ti-tcase 5 false
      (cons (pair (pair 0 nil) (ti-ret 3))
      (cons (pair (pair 1 nil) (t-seq (ti-prim 6 (op-sub) 0 4) (t-seq (ti-call 7 "zs-many" (zs-a2 6 1)) (ti-ret 7)))) nil)) none)))))))

; Z1 bit 1, Z2 bit 2, Z3 bit 4, Z7 bit 64, then k. r1 holds 1, r6 r13 r25 r56 the bits.
(def zs-inside (-> TCode TCode) (lam (k)
  (t-seq (ti-const 1 1)
  ; Z1: a 4,096-byte cell, every byte
  (t-seq (ti-const 40 4096) (t-seq (ti-bnew 3 40) (t-seq (ti-const 2 0) (t-seq (ti-call 4 "zs-scan" (zs-a4 3 2 40 2))
  (t-seq (ti-call 6 "zs-nz" (zs-a2 4 1))
  ; Z2: bytes 1 to 7 of a 1-byte cell whose byte 0 holds 255
  (t-seq (ti-const 7 1) (t-seq (ti-bnew 8 7) (t-seq (ti-const 9 255) (t-seq (ti-bput 8 2 9) (t-seq (ti-const 10 8)
  (t-seq (ti-call 11 "zs-scan" (zs-a4 8 7 10 2)) (t-seq (ti-const 12 2) (t-seq (ti-call 13 "zs-nz" (zs-a2 11 12))
  ; Z3: a 64-byte cell after a 64-byte cell written 0xA5
  (t-seq (ti-const 19 64) (t-seq (ti-bnew 20 19) (t-seq (ti-call 21 "zs-dirty" (zs-a3 20 2 19))
  (t-seq (ti-bnew 22 19) (t-seq (ti-call 23 "zs-scan" (zs-a4 22 2 19 2)) (t-seq (ti-const 24 4) (t-seq (ti-call 25 "zs-nz" (zs-a2 23 24))
  ; Z7: Z2's reads, the cell allocated after a 64-byte cell written 0xA5
  (t-seq (ti-bnew 51 19) (t-seq (ti-call 52 "zs-dirty" (zs-a3 51 2 19))
  (t-seq (ti-bnew 53 7) (t-seq (ti-bput 53 2 9) (t-seq (ti-call 54 "zs-scan" (zs-a4 53 7 10 2)) (t-seq (ti-const 55 64) (t-seq (ti-call 56 "zs-nz" (zs-a2 54 55))
  k))))))))))))))))))))))))))))))

; Z4 bit 8, Z5 bit 16, Z6 bit 32, then k. r45 r18 r50 hold the bits.
(def zs-growth (-> TCode TCode) (lam (k)
  ; Z4: the last of 80 cells of 4,096 bytes, past the commit, the doubling arm
  (t-seq (ti-const 41 80) (t-seq (ti-call 42 "zs-many" (zs-a2 41 1)) (t-seq (ti-call 43 "zs-scan" (zs-a4 42 2 40 2))
  (t-seq (ti-const 44 8) (t-seq (ti-call 45 "zs-nz" (zs-a2 43 44))
  ; Z5: a 4 MiB cell, the need arm
  (t-seq (ti-const 14 4194304) (t-seq (ti-bnew 15 14) (t-seq (ti-call 16 "zs-scan" (zs-a4 15 2 14 2))
  (t-seq (ti-const 17 16) (t-seq (ti-call 18 "zs-nz" (zs-a2 16 17))
  ; Z6: an 8 MiB cell, the growth from the end the need arm published
  (t-seq (ti-const 46 8388608) (t-seq (ti-bnew 47 46) (t-seq (ti-call 48 "zs-scan" (zs-a4 47 2 46 2))
  (t-seq (ti-const 49 32) (t-seq (ti-call 50 "zs-nz" (zs-a2 48 49))
  k)))))))))))))))))

(def zs-bits-inside TCode
  (t-seq (ti-prim 26 (op-bor) 6 13) (t-seq (ti-prim 27 (op-bor) 26 25) (t-seq (ti-prim 28 (op-bor) 27 56) (ti-ret 28)))))
(def zs-bits-full TCode
  (t-seq (ti-prim 26 (op-bor) 6 13) (t-seq (ti-prim 27 (op-bor) 26 25) (t-seq (ti-prim 28 (op-bor) 27 56)
  (t-seq (ti-prim 29 (op-bor) 28 45) (t-seq (ti-prim 30 (op-bor) 29 18) (t-seq (ti-prim 31 (op-bor) 30 50) (ti-ret 31))))))))

(def zs-entry-full TIFn (ti-fn "zs-entry" 1 60 (zs-inside (zs-growth zs-bits-full))))
(def zs-entry-inside TIFn (ti-fn "zs-entry" 1 60 (zs-inside zs-bits-inside)))

; the consumer cells: bit 1 nb-sa-un-pack's high family byte and trailing NUL, bit 2
; bytes 5 and 13 of nb-pollfd-fill, bit 4 bytes 5, 13 and 21 of nb-pollfd3-fill
(def zs-entry-cons TIFn (ti-fn "zs-entry" 1 40
  (t-seq (ti-const 1 1) (t-seq (ti-bnew 2 1) (t-seq (ti-const 3 97) (t-seq (ti-const 4 0) (t-seq (ti-bput 2 4 3)
  (t-seq (ti-call 5 "nb-sa-un-pack" (cons 2 nil))
  (t-seq (ti-bget 6 5 1) (t-seq (ti-const 7 3) (t-seq (ti-bget 8 5 7) (t-seq (ti-prim 9 (op-bor) 6 8)
  (t-seq (ti-call 10 "nb-pollfd-fill" (zs-a2 4 4))
  (t-seq (ti-const 11 5) (t-seq (ti-bget 12 10 11) (t-seq (ti-const 13 13) (t-seq (ti-bget 14 10 13) (t-seq (ti-prim 15 (op-bor) 12 14)
  (t-seq (ti-call 16 "nb-pollfd3-fill" (zs-a3 4 4 4))
  (t-seq (ti-bget 17 16 11) (t-seq (ti-bget 18 16 13) (t-seq (ti-const 19 21) (t-seq (ti-bget 20 16 19) (t-seq (ti-prim 21 (op-bor) 17 18) (t-seq (ti-prim 22 (op-bor) 21 20)
  (t-seq (ti-call 23 "zs-nz" (zs-a2 9 1)) (t-seq (ti-const 24 2) (t-seq (ti-call 25 "zs-nz" (zs-a2 15 24)) (t-seq (ti-const 26 4) (t-seq (ti-call 27 "zs-nz" (zs-a2 22 26))
  (t-seq (ti-prim 28 (op-bor) 23 25) (t-seq (ti-prim 29 (op-bor) 28 27) (ti-ret 29)))))))))))))))))))))))))))))))))

(def zs-off (-> (Maybe I64) I64) (lam (m) (case m ((some v) v) (none 0))))
(def zs-elf (=> (List TIFn) I64)
  (lam (fns)
    (case (emit (app-tfn fns (app-tfn native-lib link-lib)) nil)
      ((pair code offs)
        (do (put (bytes->str (assemble-elf code (zs-off (offs-lookup offs "zs-entry")) (zs-off (offs-lookup offs "heapptr"))
              (zs-off (offs-lookup offs "heapbase")) (zs-off (offs-lookup offs "heapend")) (zs-off (offs-lookup offs "heapreserve"))))) 0)))))

(def zs-helpers (List TIFn) (cons zs-scan (cons zs-dirty (cons zs-nz (cons zs-many nil)))))
(def zero-subject-full (=> I64 I64) (lam (n) (zs-elf (cons zs-entry-full zs-helpers))))
(def zero-subject-inside (=> I64 I64) (lam (n) (zs-elf (cons zs-entry-inside zs-helpers))))
(def zero-subject-cons (=> I64 I64) (lam (n) (zs-elf (cons zs-entry-cons (cons zs-nz nil)))))
```

**The overlays.** Each replaces `memory/alloc-growing.chiral` in a scratch `lib/`. After
`x-gbnw` runs, `rax` holds the cell and `rcx` the new `heapptr`
(`lib/lowering/x64/mach.chiral:699-700`), and `e-stheap` stores `rcx`
(`lib/lowering/mach/asm-reloc.chiral:103`).

`tools/test/samples/e255/alloc-fill.chiral`:

```
; M-FILL: 0xA5 over every fresh payload and its padding. Reddens every row.
(import "memory/alloc")
(import "lowering/mach/mach")
(import "lowering/x64/mach")
(import "prelude/list")
(def zm-app (-> (List Asm) (List Asm) (List Asm)) (lam (a b) (case a (nil b) ((cons h t) (cons h (zm-app t b))))))
(def zm-fill (List Asm)
  (cons (a-bytes (bc3 (b1 87) (b1 81) (b1 80)))                 ; push rdi; push rcx; push rax
  (cons (a-bytes (bcat (bc3 (b1 72) (b1 141) (b1 120)) (b1 8))) ; lea rdi, [rax+8]
  (cons (a-bytes (bc3 (b1 72) (b1 41) (b1 249)))                ; sub rcx, rdi (rcx held the new heapptr)
  (cons (a-bytes (bcat (bcat (b1 176) (b1 165)) (bcat (b1 243) (b1 170)))) ; mov al, 0xA5; rep stosb
  (cons (a-bytes (bc3 (b1 88) (b1 89) (b1 95)))                 ; pop rax; pop rcx; pop rdi
  (the (List Asm) nil)))))))
(def zm-bytes (-> Mach (-> I64 I64 (List Asm)))
  (lam (m) (lam (dst len) (zm-app ((mach-gbnw m) dst len) zm-fill))))
(def alloc-growing Alloc
  (alloc mach-galo zm-bytes (lam (m slot) (the (List Asm) nil)) (lam (m slot) (the (List Asm) nil)) (lam (m src) (the (List Asm) nil))))
```

`tools/test/samples/e255/alloc-past.chiral`, whose `jb +17` skips the 17 bytes of the fill:

```
; M-PAST: the fill, past the first 256 KiB only. Reddens the growth rows and nothing inside the commit.
(import "memory/alloc")
(import "lowering/mach/mach")
(import "lowering/x64/mach")
(import "prelude/list")
(def zm-app (-> (List Asm) (List Asm) (List Asm)) (lam (a b) (case a (nil b) ((cons h t) (cons h (zm-app t b))))))
(def zm-fill (List Asm)
  (cons (a-bytes (b1 87))                                       ; push rdi
  (cons (a-rel 7 e-ldrdi "heapbase")                            ; rdi = *heapbase
  (cons (a-bytes (bcat (bc3 (b1 72) (b1 129) (b1 199)) (b4 262144))) ; add rdi, 0x40000
  (cons (a-bytes (bc3 (b1 72) (b1 57) (b1 248)))                ; cmp rax, rdi
  (cons (a-bytes (b1 95))                                       ; pop rdi
  (cons (a-bytes (bcat (b1 114) (b1 17)))                       ; jb +17, over the fill
  (cons (a-bytes (bc3 (b1 87) (b1 81) (b1 80)))                 ; push rdi; push rcx; push rax
  (cons (a-bytes (bcat (bc3 (b1 72) (b1 141) (b1 120)) (b1 8))) ; lea rdi, [rax+8]
  (cons (a-bytes (bc3 (b1 72) (b1 41) (b1 249)))                ; sub rcx, rdi
  (cons (a-bytes (bcat (bcat (b1 176) (b1 165)) (bcat (b1 243) (b1 170)))) ; mov al, 0xA5; rep stosb
  (cons (a-bytes (bc3 (b1 88) (b1 89) (b1 95)))                 ; pop rax; pop rcx; pop rdi
  (the (List Asm) nil)))))))))))))
(def zm-bytes (-> Mach (-> I64 I64 (List Asm)))
  (lam (m) (lam (dst len) (zm-app ((mach-gbnw m) dst len) zm-fill))))
(def alloc-growing Alloc
  (alloc mach-galo zm-bytes (lam (m slot) (the (List Asm) nil)) (lam (m slot) (the (List Asm) nil)) (lam (m src) (the (List Asm) nil))))
```

`tools/test/samples/e255/alloc-rewind.chiral`:

```
; M-REWIND: heapptr moves back by the cell's size, unzeroed, floored at heapbase. Lands a cell on used bytes.
(import "memory/alloc")
(import "lowering/mach/mach")
(import "lowering/x64/mach")
(import "prelude/list")
(def zm-app (-> (List Asm) (List Asm) (List Asm)) (lam (a b) (case a (nil b) ((cons h t) (cons h (zm-app t b))))))
(def zm-rewind (-> I64 (List Asm))
  (lam (len)
    (cons (a-bytes (b1 87))                                     ; push rdi
    (cons (a-rel 7 e-ldheap "heapptr")                          ; rax = *heapptr
    (cons (a-rel 7 e-ldrdi "heapbase")                          ; rdi = *heapbase
    (cons (a-bytes (bc3 (x-load-rcx len) x-add-rcx-15 x-and-rcx-align)) ; rcx = the cell's size
    (cons (a-bytes (bc3 (b1 72) (b1 41) (b1 200)))              ; sub rax, rcx
    (cons (a-bytes (bc3 (b1 72) (b1 137) (b1 193)))             ; mov rcx, rax
    (cons (a-bytes (bc3 (b1 72) (b1 57) (b1 249)))              ; cmp rcx, rdi
    (cons (a-bytes (bcat (b1 114) (b1 7)))                      ; jb +7, over the store
    (cons (a-rel 7 e-stheap "heapptr")                          ; *heapptr = rcx
    (cons (a-bytes (b1 95))                                     ; pop rdi
    (the (List Asm) nil)))))))))))))
(def zm-bytes (-> Mach (-> I64 I64 (List Asm)))
  (lam (m) (lam (dst len) (zm-app (zm-rewind len) ((mach-gbnw m) dst len)))))
(def alloc-growing Alloc
  (alloc mach-galo zm-bytes (lam (m slot) (the (List Asm) nil)) (lam (m slot) (the (List Asm) nil)) (lam (m src) (the (List Asm) nil))))
```

`tools/test/samples/e255/alloc-rewind-zero.chiral`:

```
; M-REWIND-ZERO: M-REWIND, then zero the cell's len bytes and leave its padding. Z7 alone convicts.
(import "memory/alloc")
(import "lowering/mach/mach")
(import "lowering/x64/mach")
(import "prelude/list")
(def zm-app (-> (List Asm) (List Asm) (List Asm)) (lam (a b) (case a (nil b) ((cons h t) (cons h (zm-app t b))))))
(def zm-rewind (-> I64 (List Asm))
  (lam (len)
    (cons (a-bytes (b1 87))                                     ; push rdi
    (cons (a-rel 7 e-ldheap "heapptr")                          ; rax = *heapptr
    (cons (a-rel 7 e-ldrdi "heapbase")                          ; rdi = *heapbase
    (cons (a-bytes (bc3 (x-load-rcx len) x-add-rcx-15 x-and-rcx-align)) ; rcx = the cell's size
    (cons (a-bytes (bc3 (b1 72) (b1 41) (b1 200)))              ; sub rax, rcx
    (cons (a-bytes (bc3 (b1 72) (b1 137) (b1 193)))             ; mov rcx, rax
    (cons (a-bytes (bc3 (b1 72) (b1 57) (b1 249)))              ; cmp rcx, rdi
    (cons (a-bytes (bcat (b1 114) (b1 7)))                      ; jb +7, over the store
    (cons (a-rel 7 e-stheap "heapptr")                          ; *heapptr = rcx
    (cons (a-bytes (b1 95))                                     ; pop rdi
    (the (List Asm) nil)))))))))))))
(def zm-zero (List Asm)
  (cons (a-bytes (bc3 (b1 87) (b1 81) (b1 80)))                 ; push rdi; push rcx; push rax
  (cons (a-bytes (bcat (bc3 (b1 72) (b1 141) (b1 120)) (b1 8))) ; lea rdi, [rax+8]
  (cons (a-bytes (bc3 (b1 72) (b1 139) (b1 8)))                 ; mov rcx, [rax], the length word
  (cons (a-bytes (bcat (bcat (b1 49) (b1 192)) (bcat (b1 243) (b1 170)))) ; xor eax, eax; rep stosb
  (cons (a-bytes (bc3 (b1 88) (b1 89) (b1 95)))                 ; pop rax; pop rcx; pop rdi
  (the (List Asm) nil)))))))
(def zm-bytes (-> Mach (-> I64 I64 (List Asm)))
  (lam (m) (lam (dst len) (zm-app (zm-rewind len) (zm-app ((mach-gbnw m) dst len) zm-zero)))))
(def alloc-growing Alloc
  (alloc mach-galo zm-bytes (lam (m slot) (the (List Asm) nil)) (lam (m slot) (the (List Asm) nil)) (lam (m src) (the (List Asm) nil))))
```

**The mutants**, each a scratch copy of `lib/`. An edit is refused unless its needle
occurs once and the file changed, by `edit` as at `tools/test/peel-index.sh:48-56`. A refused
edit empties that mutant's source file, so its row fails at the source check. M-FIXED-FILL
needs this: its second edit changes the value arm, the subject allocates no value cell, and
with that edit refused the row still read its pin.

| mutant | built by | subjects, first then second | pinned |
|---|---|---|---|
| M-FILL | copy `alloc-fill.chiral` over `memory/alloc-growing.chiral` | full, cons | `exit 127 [Z1 Z2 Z3 Z4 Z5 Z6 Z7]; exit 7 [C1 C2 C3]` |
| M-PAST | copy `alloc-past.chiral` over it | full, cons | `exit 56 [Z4 Z5 Z6]; exit 0 []` |
| M-REWIND | copy `alloc-rewind.chiral` over it | full, cons | `exit 76 [Z3 Z4 Z7]; exit 0 []` |
| M-REWIND-ZERO | copy `alloc-rewind-zero.chiral` over it | full, cons | `exit 64 [Z7]; exit 0 []` |
| M-UNROUND | in `lowering/tal/sys.chiral`, `(cons 5 (cons 13 (cons 1 (cons 3 nil))))` to `(cons 5 (cons 8 (cons 1 (cons 3 nil))))`, which reverts `M11` | full, cons | `exit 2 [Z2]; exit 0 []` |
| M-FIXED-FILL | copy `alloc-fill.chiral` over it, then `(mach-gbnw m) dst len` to `(mach-bnw m) dst len` and `(alloc mach-galo zm-bytes` to `(alloc mach-alo zm-bytes` | inside, full | `ran, exit 71; killed by signal 4` |
| M-FIXED-GROW | copy `memory/alloc-fixed.chiral` over it, then `(def alloc-fixed Alloc` to `(def alloc-growing Alloc` and `    mach-bnw` to `    mach-gbnw`, four spaces in each | inside, full | `ran, exit 0; ran, exit 0` |

M-FILL's overlay source is compared against `lib/memory/alloc-growing.chiral`, as are M-PAST's and both
rewinds'. M-UNROUND's is compared against `lib/lowering/tal/sys.chiral`, and both M-FIXED sources against
`lib/memory/alloc-fixed.chiral`. The `alloc-fixed` policy itself is `memory/alloc-fixed.chiral` copied over
the same path with its `def` renamed, so a change to that file reaches the gate, and M-FIXED-GROW is that
reach run.

**The front end, `tools/test/zero-contract.sh`.** The form of
`tools/test/peel-index.sh:26-47`: `set -uo pipefail`, `$CC` from `CHIRALITY_COMPILE` or the
promoted binary, `JB_REPO`, `judge.sh` sourced, a `mktemp -d` under a trap. It exports
`CHIRALITY_NO_CACHE=1`, since each policy is a mutated tree
(`bin/chirality-resolve.sh:80-82`). One helper builds each subject, and a failed step leaves
no file, which the judge reads as `se-noexec`:

```
# subject LIB ENTRY OUT -> the ELF ENTRY emits under the Alloc in LIB
subject() {
  rm -f "$3" "$3.gen"
  ( JB_LIB="$1" judge_blob "$GEN" "$2" ) >"$3.blob" || { say "$3 did not resolve"; return 1; }
  ( ulimit -s unlimited; "$CC" <"$3.blob" >"$3.gen" ) && [ -s "$3.gen" ] && chmod +x "$3.gen" \
    || { say "$3's generator did not build"; rm -f "$3.gen"; return 1; }
  ( ulimit -s unlimited; "$3.gen" >"$3" ) && [ -s "$3" ] && chmod +x "$3" \
    || { say "$3 was not emitted"; rm -f "$3"; }
  rm -f "$3.gen" "$3.blob"
}
```

Entries are `zero-subject-full`, `zero-subject-inside` and `zero-subject-cons`. It hands the
judge these lines on stdin, then runs it last, built by `judge_build`:

```
full <elf>            zero-subject-full over $REPO/lib
cons <elf>            zero-subject-cons over $REPO/lib
fixed-inside <elf>    zero-subject-inside under the alloc-fixed overlay
fixed-full <elf>      zero-subject-full under the alloc-fixed overlay
mut <label> <base-src> <mut-src> <first-elf> <second-elf>   one per mutant, the table's order
```

**The judge, `prog/gate-zero-contract.chiral`,** entry `gate-zero-contract-main`, imports as
`prog/gate-pin.chiral:45-51`, deadline `(dl-ms 60000)` and `gr-none` as `:364`. Its
tally name is `zero-contract`. Its rows, 20:

| row | reads | want | rank |
|---|---|---|---|
| Z1 to Z7 | bit 1, 2, 4, 8, 16, 32, 64 of `full`'s exit, from `(% (/ code bit) 2)` | 0 | 3, `pv-meaning` of the statement at `mach.chiral:649-655` |
| C1 to C3 | bit 1, 2, 4 of `cons`'s exit | 0 | 3, the same |
| F1 | `fixed-inside` under `gj-run-show` | `ran, exit 0` | 3, the same |
| F2 | `fixed-full` under `gj-run-show` | `killed by signal 4` | 3, `x-trap` at `mach.chiral:461` |
| M0 | the `mut` labels in order | the seven labels of the table | 3 |
| one per mutant | the source pair, then the pair of subjects | each pinned text in the table | 4, labelled in the header as pinned from this run, a regression net |

- A row that did not run to an exit fails with `gj-run-show`. A failing Z or C row prints the
  whole status, with a line in the judge's header stating that 1 and 2 are also
  `nb-arena-fail`'s statuses (`sys.chiral:139`, `:151`).
- A Z row whose status is 128 or above, or a C row whose status is 8 or above, fails printing
  that status. No bit names it, and a read of the named bits alone would pass.
- The base rows and a mutant's bracketed red set come from one table of label and bit, so
  a mutant's set is what the base rows would print, as `prog/gate-pin.chiral:39-43` holds.
- A mutant row fails when its base or its source is empty, or the two are equal. `:430`
  tests the base's length alone, so copying it misses an empty source.

The Z and C rows are the bits of one exit status each, so each subject runs once.

### Step 2: the statement, on both arms
- **Target:** `lib/lowering/x64/mach.chiral:649-655`, `lib/lowering/tal/bytes.chiral:773`,
  `lib/memory/alloc.chiral:6`.
- **Change:** the three comments, each holding its line count, so no citation below them
  moves. `mach.chiral`, blank lines kept between the four:

  ```
  ; a fresh byte cell reads zero in every byte nobody wrote, to the start of the next

  ; cell, padding included. x-bnw and x-gbnw bump and store the length only, over fresh

  ; anonymous pages no cell reuses, so an Alloc policy that hands back used bytes owes

  ; the zeros itself. Phase 56, tools/test/zero-contract.sh, reddens when one does not.
  ```

  `bytes.chiral:773`:
  `; ti-bnew does not zero its payload (x-bnw and x-gbnw bump and store the length only), so`

  `alloc.chiral:6`:
  `; which was dropped 2026-09-01, so it has ZERO importers; phase 56 compiles it as an overlay.`
- **Size:** S.
- **Build rule.** These are compiler source, so [[working-discipline]] applies: `C1` from the
  blob under `(ulimit -s unlimited; …)`, a non-empty check, `cmp`. Measured with this text: a
  904,520 B blob against 904,444 B, `C1` byte-identical to `bin/chirality-bin` and to `C2`,
  1,548,664 B, sha256 `6bdc4d38…`. So `C1 == C2` converges and nothing is promoted. A `C1`
  that differs means a change outside these comments reached the blob: stop and report.

### Step 3: the tree reads the gate
- **Target and change:**
  - `docs/definitions/bug-classes.md:56`: the uninitialized-read row's pin column reads phase 56,
    and its `test_native` sentence goes.
  - `docs/definitions/open-edges.md:720-725`: item 22's open half reads that phase 56 compiles
    `alloc-fixed` as an overlay and a program still does not import it.
  - `records/lenses/limits.md:69`: LIM-05's "no gate compiles it" gets the same correction,
    with zero importers still true by its re-runnable grep at `:70`.
  - `docs/banks/verification.md:454`: "no gate compiles it any more" reads that phase 56 compiles
    it as an overlay.
  - `docs/banks/memory.md`, Shard 1 (`:87`): one sentence pointing at the statement and the phase.
  - `docs/elements/catalog.md:686`: "four mutant `Alloc` instances" becomes "seven mutants",
    and the row's pin column stays owed. `docs/elements/ledger.md:508`: the state moves.
  - `docs/arcs/memory-discipline-arc.md`: `M10`'s row and resume note. The `test_native` clauses
    in its row and at `:133` and `:148` go, since step 2 removes that name.
- **Size:** S. No `lib/` or `prog/`.

## 4. Conformance gate

- **Baseline:** phase 56, its judge, its generator and its overlays are absent. The contract
  holds today, measured at `full` exit 0, and nothing reddens if it stops. `M11`'s candidate
  suite read 701 passed, 96 roots.
- **Expected:** phase 56 prints 20 rows `ok` and `zero-contract: 20 passed, 0 failed`.
  Measured on the scratch tree in 18.2 s, the rows reading:

  ```
  M-FILL: RUN, killed, exit 127 [Z1 Z2 Z3 Z4 Z5 Z6 Z7]; exit 7 [C1 C2 C3]
  M-PAST: RUN, killed, exit 56 [Z4 Z5 Z6]; exit 0 []
  M-REWIND: RUN, killed, exit 76 [Z3 Z4 Z7]; exit 0 []
  M-REWIND-ZERO: RUN, killed, exit 64 [Z7]; exit 0 []
  M-UNROUND: RUN, killed, exit 2 [Z2]; exit 0 []
  M-FIXED-FILL: RUN, killed, ran, exit 71; killed by signal 4
  M-FIXED-GROW: RUN, killed, ran, exit 0; ran, exit 0
  ```

  The suite gains those 20 over its count at that run, roots stay 96, and
  `tools/test/registration.sh` stays green with the new line.
- **Named phase:** 56, `run_phase 56 "the zero contract pinned (E255)"   zero-contract.sh`.
- **Mutant:** the seven of step 1, each run and each with its exact status pinned.

  | row | killed by |
  |---|---|
  | Z1, Z2 | M-FILL |
  | Z3 | M-FILL, M-REWIND |
  | Z4 | M-FILL, M-PAST, M-REWIND |
  | Z5, Z6 | M-FILL, M-PAST |
  | Z6's growth | M-UNROUND, exit 2 |
  | Z7 | M-FILL, M-REWIND, and M-REWIND-ZERO alone |
  | C1, C2, C3 | M-FILL |
  | F1 | M-FIXED-FILL, exit 71, its bits Z1, Z2, Z3 and Z7 |
  | F2 | M-FIXED-GROW, exit 0 where the trap belongs |

  The rows fire on `lib/` itself as well as through the pins: on a scratch tree whose real
  `lib/memory/alloc-growing.chiral` held M-PAST, the phase printed `Z4`, `Z5` and `Z6` as
  `bit set, exit 56`, plus the M-PAST row refusing a source equal to its base, 16
  passed, 4 failed. The implement run repeats that once and records it.
- **Under load.** The phase shares one thing with other runs: `gj-run` makes
  `/sys/fs/cgroup/chirality-run-<pid>` for each of its 18 spawns. Its files sit under `mktemp -d`, and
  `CHIRALITY_NO_CACHE=1` holds the resolver's cache off. Live runs differ in pid, so concurrent
  agents do not collide with each other: four copies at once, twice, each read 20 passed. A
  directory a killed runner left (`records/lenses/gaps.md`, GAP-33) meets a reused pid as errno
  17, `se-nocgroup`. With every name taken in a private cgroup, 19 rows failed naming that errno, and M0,
  which spawns nothing, stayed green. So a collision reads red and never green, and a re-run clears it.
  At the 4 stale directories and `pid_max` of 12,288 read today, that is about 0.6% of runs. GAP-33
  owns the sweep. This element adds none.
- **Done when:** `tools/test/run-tests.sh` shows phase 56 green at 20 rows with every other phase as
  before, `C1` equals `bin/chirality-bin`, and `git status` shows `bin/chirality-bin` unchanged.

## 5. Residue and links

- **Deliberately unbuilt:**
  - A release policy's subject and overlay: `E82` and `E83`, each adding an overlay and a
    subject that dirties, releases, re-allocates and reads a payload and its padding
    (`docs/arcs/parts/memory-discipline-M10.md:252`). `alo-renter`, `alo-rexit` and `alo-drop` have no caller, so the release
    has no TAL form today.
  - Selecting a policy without an overlay: `E85`.
  - The `bget` overread that lets a surface program reach padding: `enforcement/N22`.
  - A surface primitive for a fresh cell, Shape C: no roster row, unopened, and it needs this gate first.
  - `nb-signal` and `nb-rb-parent`, which return no cell for a subject to read, and a
    row against a listener, since the suite has none and `sock-listen` does not lower
    (`docs/arcs/parts/memory-discipline-M10.md:248`). They stay read, as the design's table has them.
  - The statement of step 2 has no row. Deleting that comment reddens nothing, and the
    phase is what it points at.
  - `M11`'s boundary. A target within 4,095 B below 2^63 wraps negative at
    `sys.chiral:192-194`, passes the ceiling test at `:136`, and `mprotect` refuses it,
    so it now exits 2 where it exited 1. That is `M11`'s agent's reading, and this run's reading
    of those lines agrees. No probe ran, and no row here reaches it: the subject stops at
    8 MiB. **Owed outside this file:** a line on `M11`'s row or on `E90`, since
    either status is an honest exit with no message.
- **Owed research:** the `mmap(2)` and `mprotect(2)` pin of §2, queued. How a published
  allocator pins zero-on-fresh or poisons a fresh block stays unqueued (`docs/arcs/parts/memory-discipline-M10.md:156-158`),
  and nothing here relies on it.
- **Follow-on:** `memory-discipline/M2`, `memory-discipline/M3` and `memory-discipline/M8`,
  which keep this gate, under `E82` and `E83` where minted.
- **Related:** [[arcs/memory-discipline-arc]], [[arcs/parts/memory-discipline-M10]], [[banks/memory]],
  [[bug-classes]], [[testing-floors]], [[working-discipline]], `E90`.
