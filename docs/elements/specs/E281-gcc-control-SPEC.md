---
element: E281
slug: gcc-control
title: "**The outside control: ChaCha20's block on bin/chirality-bin against gcc -O2, on one host**"
design: arcs/parts/emitted-speed-X5.md
status: audited
updated: 2026-11-07
---

# E281 SPEC: **The outside control: ChaCha20's block on bin/chirality-bin against gcc -O2, on one host**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/emitted-speed-X5.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

## 1. Deliverable

- **After this runs:** `tools/bench/crypto-kernel.sh gcc` prints, on the shipping
  `bin/chirality-bin`, a host block that names the binary, `gcc`'s version, `HEAD`, the
  dirty paths under `lib/` and `prog/` and the shipping pass set, then a per-block slope
  for ChaCha20's block on each side with its min to max band and a ratio band, after both
  sides agree on the folded first output word and on the RFC 8439 §2.3.2 vector; and
  `docs/benchmarks/chacha20-gcc-control.md` carries that run's lines and states no bar.
- **Chosen shape:** Shape A, a `gcc` mode in the existing driver
  (`docs/arcs/parts/emitted-speed-X5.md:209-217`), with the method its questions 1 to 10
  settle (`:221-230`).
- **The figure is requirement 3's, and the design's probe is not it.** Requirement 3 asks
  for a band against a named outside control and carries the ratio it should reach as
  OWED (`docs/arcs/emitted-speed-arc.md:267-273`). P8's 72x, and 46x to 81x by medians
  (`emitted-speed-X5.md:98`), were taken under rising load as the gap's size for the
  design (`:101-103`). The document quotes only what the mode prints, and cites P8 nowhere
  as a figure.
- **Non-goals:** no bar, no pass or fail on the ratio (design Q8); no phase in
  `tools/test/run-tests.sh` (§4); no second control at the best implementation per
  machine (Q11); no line under `lib/` or `prog/`; no change to the `alloc`, `sites`,
  `time` or `xor` modes or to what `all` runs; no bank (Q13).

## 2. What the code forces

### Prior art for the forks this SPEC takes

The design's forks rest on `records/findings.md` FD-93: run test and control on one
instance (§2, `:3585`, `PBLAABER:142`), interleave the two sides run by run (§1, `:3583`,
`PBBENCHSTAT:375`), and normalize against an outside reference without gating on it (§3
and §5, `:3587`, `:3591`). This SPEC takes three smaller forks of its own: the slope's
statistics per pass (min and median, after `benchstat`'s median summary, FD-93 §1), one
discarded warm-up round per pass (after `crypto-kernel.sh:115`'s two warm-ups), and a
checksum checked on every timed run (after the anti-fold convention,
`docs/benchmarks/README.md:64-67`). No published source was read for the warm-up count;
it is this tree's convention and the SPEC names it as such. No pin is owed.

### The targets

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `tools/bench/crypto-kernel.sh:9`, `:19`, `:133-190` | a `gcc` mode beside `alloc`, `sites`, `time`, `xor` | the dispatch is one `if [ "$MODE" = x ] \|\| [ "$MODE" = all ]` block per mode; `all` is `docs/benchmarks/crypto-kernel-allocation.md`'s re-run | constrains: the `gcc` block tests `"$MODE" = gcc` alone, so `all` neither needs `gcc` nor changes its runtime |
| `tools/bench/crypto-kernel.sh:25-38` | the subject reuses the driver's key, nonce and header | `common.inc` binds the RFC key and nonce once and `hdr` imports `prelude`, `crypto/chacha`, `ports/stdio`, `ports/process`; no `ports/fd` | constrains: the stdin subject adds `(import "ports/fd")` after `hdr` |
| `tools/bench/crypto-kernel.sh:57-72`, `:74-79` | a stdin-fed subject on the `gen` pattern | `gen` fixes `compile-main`'s body to a heap-allocated delta over an `$N` baked into source, and `sA` folds `(bget … 0)`, the first byte | constrains: the subject is written by its own heredoc, not through `gen`; it folds `(unpack-u32 (chacha-block k v i) 0)` (`lib/prelude/prelude.chiral:102`), the first word, as P1 did |
| `lib/ports/fd.port:34`, `lib/prelude/prelude.chiral:92` | `(read 0 20)` then `str->i64` | `read` is `(=> I64 I64 Bytes)`; `bytes->str` is an extern | agrees |
| `lib/prelude/prelude.chiral:139-161` | `str->i64` parses the count | any byte outside `0`-`9` after an optional leading `-` makes the whole result 0, so `"5000\n"` reads 0 | constrains: the driver writes each count with `printf '%s'`, no newline, into a file the run reads by redirect; mutant MN in §4 runs the newline case |
| `lib/crypto/chacha.chiral:150-155` | `chacha-block key nonce ctr` over counters | refuses to an empty `Bytes` unless `cc-args-ok` holds (`:56`), a counter in `[0, 2^32)`; counters 1 to 1,000,000 hold | agrees |
| `lib/lowering/compile-back.chiral:251-254` | the shipping pass set is `fold` alone (design Shape A, Q9, §7's FIX) | `opt-tfns` maps `fold` over every TFn; the shipping emit is `emit` (`lib/lowering/compile-emit.chiral:394`), which passes `x64-peep` to `emit-with-peep` (`lib/lowering/x64/emit.chiral:11-12`, `lib/lowering/x64/mach.chiral:1341`). `E280`'s catalog row names the same set, `shipping-passes` as `(p-fold p-peep)` (`docs/elements/catalog.md:711`) | constrains: the pass set is `fold` and `x64-peep`. The shape, printing the set, stands; the design's parenthetical is wrong, so the driver reads the set from source and never prints a constant |
| `tools/bench/crypto-kernel.sh:128-131` | the host block gains the size, `gcc`'s version, the dirty paths and the pass set | prints date, short `HEAD`, vCPU, load, CPU, MHz, `MemTotal` and a 24-hex sha256 prefix, for every mode | constrains: the new lines print inside the `gcc` block, after the shared block, so the other modes' output is unchanged |
| `tools/bench/crypto-kernel.sh:113-122` | each side timed at two lengths, interleaved | `bench` times one ELF ten times in a row after two warm-ups, through `time` on a subshell with `ulimit -s unlimited` | constrains: the `gcc` mode needs its own timing loop, one round being one run of each of the four ELFs; it keeps `bench`'s subshell form, which the slope cancels as a constant |
| arena ceiling, P2 and P7 (`emitted-speed-X5.md:92`, `:97`) | the ledger check reads "the mode's two checksums equal at every length" (`docs/elements/ledger.md:534`) | the chirality side allocates 5,776 B per block and reclaims nothing, so 1,000,000 blocks is 5.78 GB on an 8,153,320 kB host, ⚑ 69% of `MemTotal` on a shared guest: it fits on paper and leaves no headroom, which is why it is not run | constrains: the cross-check runs both sides at 1, 5,000, 25,000 and 200,000 blocks (200,000 is 1.16 GB); at 1,000,000 the C side alone runs, and every timed run's sink must equal its length's checked value, so a C sink that moves between runs refuses the figure |
| `docs/elements/ledger.md:534-535` | the category `bench` is this design's to name, shared with `X6` | both rows already read `bench`, written by the mints | agrees; nothing owed |
| ⚑ `docs/benchmarks/README.md:37-40`, `:63-66` | the README gains the entry and its harness line names `tools/bench/` | the list's last entry is `neuron-loop-allocation.md`; `:63-66` names `scaffold/bench/` as a private-only harness | agrees |

- **Constraints carried into §3:** the `gcc` block is outside `all`; the subject has its
  own heredoc with `ports/fd` and folds the first word; counts are written without a
  newline; the pass set is read from `HEAD`'s source at two seats and printed as `fold`
  and `x64-peep`; the 1,000,000-block length is C-only, checked by sink constancy.
- **Refusals:** none. The pass-set error is a fact inside the shape and owes the design a
  correction, not a re-decision: §5 names it.

## 3. Change plan (ordered, commit-sized)

No step touches `lib/` or `prog/`. The build rule governs compiler source; "Everything
that is not the compiler has no ceremony" (`docs/definitions/working-discipline.md:72`),
and the design's size line says the same (`emitted-speed-X5.md:252-253`). The subjects
are generated under `$W`, outside the tree, as every existing mode's are
(`crypto-kernel.sh:5-7`, `:17`). `E282`'s `trace` mode edits the same driver (design R2,
`:344-345`); the two builds run one after the other, in either order, and the second
rebases on the first.

### Step 1: the `gcc` mode

- **Target:** `tools/bench/crypto-kernel.sh`: the usage line `:9`, and one new block after
  `:190`, `if [ "$MODE" = gcc ]; then … fi`.
- **Change:**
  1. Usage reads `[alloc|time|xor|sites|all|gcc]`, with one comment line that `all` does
     not run `gcc`.
  2. Refuse with exit 2 and `gcc not found` when `command -v gcc` fails.
  3. **The C subject**, `$W/cg.c` from a heredoc: RFC 8439 §2.3's block, 16 `uint32_t`
     state words from the four constants, the key read little-endian, the counter and the
     nonce `00 00 00 09 00 00 00 4a 00 00 00 00`; ten double rounds of four column and
     four diagonal quarter-rounds; the feed-forward add; the output's word 0. `main` reads
     `N` from `argv[1]` and a key offset from `argv[2]`, key byte `j` being
     `(j + off) & 0xff`, so offset 0 is the RFC key (P4's form, `:94`); folds word 0 by
     xor over counters 1 to `N` from 0; stores the fold to a `volatile uint32_t` and
     prints it `%u`. Built twice: `gcc -O2 -o $W/e-cg` and
     `gcc -O2 -fno-tree-vectorize -o $W/e-cg-nv`, and listed once with `gcc -O2 -S`.
  4. **The chirality subject**, `$W/sG.prog`: `hdr`, `(import "ports/fd")`, a loop
     `lp k v i acc` folding `(unpack-u32 (chacha-block k v i) 0)` by `bxor` from `i = N`
     down to 1, and a `compile-main` that binds `bk-key` and `bk-nonce` once, reads `N` by
     `(str->i64 (bytes->str (read 0 20)))`, and `put`s the fold and a newline. Compiled
     once by `"$CH" compile`. Counts are files `$W/n-<N>` written by `printf '%s'`.
  5. **The host lines**, after the shared block: `binary` with the full sha256 of
     `bin/chirality-bin` and its size in bytes (`stat -c %s`); `gcc` with the first line of
     `gcc --version`; `head` with the full `HEAD`; `dirty` with the count of
     `git status --porcelain -- lib prog` lines, then each path indented; `pass-set`
     read from `git show HEAD:` of two files, each needle required to match exactly once:
     `(cons (fold t) (opt-tfns r))` in `lib/lowering/compile-back.chiral` and
     `(emit-with-peep x64 alloc-growing x64-peep fns lits)` inside `(def emit ` in
     `lib/lowering/x64/emit.chiral`. It prints `pass-set fold x64-peep (read at HEAD)`, or
     `pass-set UNKNOWN` and exits 3 before any run. `HEAD` and not the working tree,
     because the shipping binary is promoted from committed source and the working tree
     here carries dirty paths under `lib/lowering/`.
  6. **The check**, before any timing: both ELFs at 1, 5,000, 25,000 and 200,000 blocks;
     each length prints `check N=<n> c=<sink> chirality=<sink>` and `agree` or
     `DISAGREE`; at `N = 1` both must also equal 3840405776, `0xe4e7f110`
     (`RFC8439:577`), else `VECTOR`. The C side at 1,000,000 runs once and its sink is
     recorded as that length's value. Any `DISAGREE` or `VECTOR` exits 1 and prints no
     timing.
  7. **The timing:** lengths C 200,000 and 1,000,000, chirality 5,000 and 25,000 (P8's,
     `:98`). Three passes. Each pass prints `pass <p> loadavg <1 5 15>` at its start and
     end, runs one discarded warm-up round, then eleven rounds, a round being one run each
     of C 200,000, C 1,000,000, chirality 5,000, chirality 25,000 in that order. Each run
     is `{ time ( ulimit -s unlimited; <elf> … > $W/o ); } 2> $W/t` ⚑ (a C run's `…` is
     `<N> 0`, a chirality run's is `< $W/n-<N>`, and step 6's runs take the same inputs) with
     `TIMEFORMAT=%3R`, and `$W/o` must equal its length's checked sink, else `UNSTABLE`
     naming the run and exit 1.
  8. **The figure**, by `awk`, in nanoseconds per block. Per pass and side: the minimum
     and median of each length's eleven runs; the slope by minima `(min L2 - min L1) /
     (L2 - L1)` and by medians the same; the per-pass ratio chirality over C by each
     statistic. A slope at or below 0 prints `SLOPE<=0` and exits 4. Printed: one line per
     pass and side with the four statistics and two slopes; per side the point slope from
     the minima over all 33 runs per length and the band over its six per-pass slopes;
     the ratio point from those pooled minima and the ratio band over the six per-pass
     ratios (design Q4, `:224`).
  9. **Context, entering no ratio:** the count of listing lines with an `xmm` operand and
     a `p`-prefixed mnemonic at `-O2`, the same over a `-O2 -fno-tree-vectorize` listing,
     and the min to max of eleven runs of `e-cg-nv` at 1,000,000 blocks (design Q2,
     `:222`).
- **Size:** about 110 lines of shell and heredoc, above the design's 70 (`:254-258`): the
  check at four lengths, the sink test per run and the pass-set read are the difference.
  M.

### Step 2: the document and the README

- **Target:** new `docs/benchmarks/chacha20-gcc-control.md`; `docs/benchmarks/README.md`
  ⚑ after `:40` and at `:63-66`.
- **Change:** run step 1's mode once on the shipping binary, its output saved in the
  run's scratchpad. The document carries: what is measured (one kernel, ChaCha20's block,
  `lib/crypto/chacha.chiral:150-155` against a C block from RFC 8439 §2.3, and why this
  kernel, design §5); the host block verbatim; the method (two lengths per side and why,
  P5 to P7 as the reason; interleaving and its source, FD-93; point and band defined);
  the figure lines verbatim, with a table restating them; the check lines; the context
  lines; the departure from the README's `argv` to stdin and why (Q3, `:223`); the four
  mutants of §4 with their outcomes and date; and its limits: one kernel and not the
  compiler in general, the chirality lengths bounded by the arena at 5,776 B per block,
  the figure taken before `E263` to `E266` move ChaCha's cells
  (`docs/arcs/emitted-speed-arc.md:176-179`), and no bar, the ratio being
  `records/author-calls.md:54` and `:633`, both `unreviewed`. It names P8 only as the
  design's probe. The re-run line is `tools/bench/crypto-kernel.sh gcc`. The README gains
  an entry ⚑ after `:40`, the last line of the `neuron-loop-allocation.md` entry, and `:63-66` names `tools/bench/` (`crypto-kernel.sh`,
  `neuron-loop.sh`) as the harness in place of `scaffold/bench/`.
- **Size:** a document of about 150 lines, 6 README lines. M.

## 4. Conformance gate

- **Phase: none.** The mode registers nothing in `tools/test/run-tests.sh`. Requirement 3
  carries the ratio as OWED (`docs/arcs/emitted-speed-arc.md:271-273`), so nothing here
  fails a build, and the author's ruling that every gate is chirality
  (`records/author-calls.md:546`) does not reach a measurement that grades nothing; the
  design audit settled that reading (`emitted-speed-X5.md:195-201`, `:313-317`). ⚑ The
  ruling hands comparators to `:547`, which ports every comparator a gate holds; the
  `gcc` side sits in no gate, so `:547` does not reach it either. The
  agreement check of step 1.6 is the measurement's own precondition, run by the mode and
  by no suite. Should a later row turn it into a gate, that row owes it in chirality.
- **Baseline:** no driver holds a `gcc` ChaCha20 subject (`crypto-kernel.sh:9`), and no
  document under `docs/benchmarks/` sets the shipping binary, sha256 prefix
  `17a6769dc042e467f5fc6345` at design time, beside `gcc -O2` on library code
  (`docs/benchmarks/crypto-kernel-allocation.md:308`). The design audit's re-run sinks:
  3840405776, 2247560968, 220043361, 3917466098 at 1, 1,000, 20,000 and 100,000 blocks on
  both sides (`emitted-speed-X5.md:277-284`).
- **Expected:** the mode exits 0; four `check` lines read `agree`, the `N = 1` line at
  3840405776; the host block prints the full sha256, the size, `gcc` 12.2.0's line, the
  full `HEAD`, the dirty count and paths, and `pass-set fold x64-peep (read at HEAD)`;
  six per-pass lines, two slope points with bands, one ratio point with its band, three
  context lines; no `UNSTABLE`, `SLOPE<=0` or `UNKNOWN`.
- **Mutants, each run once by the implementing run on a scratch copy of the driver under
  its scratchpad, each needle refused unless it matches once.** ⚑ The driver finds the
  tree from its own path (`crypto-kernel.sh:15`), so a copy in the scratchpad finds no
  `bin/chirality` and no repository, and every mutant would read red for that alone (MP
  would pass by looking at nothing). The copy's `ROOT=` line is set to the tree's
  absolute path, and the unmutated copy runs once first and must print the expected lines
  above; a mutant reading counts only after that control.
  - MC, the C heredoc's double-round bound 10 edited to 0: `VECTOR` at `N = 1` and
    `DISAGREE` at every check length; exit 1, no timing line. ⚑ Derivation: with no
    rounds word 0 is the constant doubled, `2 * 0x61707865 mod 2^32` = 3269521610 for
    every counter, so the C fold is 3269521610 at `N = 1` and 0 at 5,000, 25,000 and
    200,000, the even lengths.
  - MN, the count files written with `printf '%s\n'`: `str->i64` reads 0
    (`prelude.chiral:139-147`), the chirality sink prints 0 at every length; `DISAGREE`
    at all four, ⚑ `VECTOR` at `N = 1` as well, the chirality side being 0 there; exit 1.
  - MV, the expected vector 3840405776 edited by one: `VECTOR` at `N = 1` with the two
    sides `agree`, which shows the vector test is not the cross-check; exit 1.
  - MP, the `fold` needle edited so it matches nothing: `pass-set UNKNOWN`, exit 3, no
    run.
- **Done when:** the mode run on the shipping binary exits 0 with the expected lines,
  MC, MN, MV and MP each read their predicted output and exit code, and every figure in
  `docs/benchmarks/chacha20-gcc-control.md` is a line of that run, quoted verbatim.

## 5. Residue and links

- **Deliberately unbuilt:**
  - The design's pass set reads `fold` alone at §2, Shape A, Q9 and §7
    (`emitted-speed-X5.md:76`, `:159-161`, `:229`, `:326-328`), and so does the catalog row's
    sense of "the shipping pass set"; the shipping emit also runs `x64-peep`. A `revisit`
    on [[arcs/parts/emitted-speed-X5]] with this run as the trigger, ⚑ an AMEND at those
    four sites; it blocks nothing, since the driver reads the set from source. ⚑ The same
    revisit carries §6's ledger check, "equal at every length" (`emitted-speed-X5.md:248`,
    `docs/elements/ledger.md:534`): this SPEC meets it at the four check lengths, and the
    1,000,000-block length is C-only under sink constancy (§2).
  - When `E280` lands, `emit` and its siblings retire into one entry
    (`docs/elements/catalog.md:711`) and step 1.5's `emit` needle stops matching, so the
    mode exits 3 until its read moves to `shipping-passes`. That edit is `E280`'s to
    carry or the next bench run's; the loud stop is the intended behaviour.
  - A second control at the best implementation per machine, design Q11, out of this row.
  - The bank for measurement against an outside control, owed to the session (design Q13
    and R1, `docs/definitions/working-discipline.md:110`).
  - The README's stale count and list (`docs/benchmarks/README.md:10`, `:44`), owned by
    [[goals/emitted-speed]] condition 5 (design R3).
  - The target ratio, `records/author-calls.md:54` and `:633`, the author's.
- **Follow-on:** `E282` (`emitted-speed/X6`), the residual tracer on the same driver;
  `E263` to `E266`, whose "after" figures this one is the "before" of.
- **Related:** [[arcs/parts/emitted-speed-X5]], [[arcs/emitted-speed-arc]] requirements
  1 and 3, [[benchmarks/crypto-kernel-allocation]], [[benchmarks/neuron-loop-allocation]],
  `records/findings.md` FD-93, `E280`, `E282`.

## 6. SPEC audit, 2026-11-08

Read against the bundle (`tools/pack/pack.py E281 --audit spec`) and the working tree,
`HEAD` `eefe48df` at the run's start. None of the files the SPEC reads
(`tools/bench/crypto-kernel.sh`, `lib/crypto/chacha.chiral`, `lib/prelude/prelude.chiral`,
`lib/ports/fd.port`, `lib/lowering/compile-back.chiral`, `lib/lowering/x64/emit.chiral`,
`lib/lowering/x64/mach.chiral`) is among the dirty paths, so the working tree is `HEAD`
for them. The design's probe sources (`cc.c`, `cc.prog`, the count files) were opened
in the session's archive; the count files carry no newline, as step 1.4 writes them.

**Verdict: PASS.** No FLAG.

- **Citation truth.** Every `file:line` above was opened. The driver's spans (`:5-7`,
  `:9`, `:15`, `:17`, `:19`, `:25-38`, `:57-72`, `:74-79`, `:113-122`, `:128-131`,
  `:133-190`) say what §2 says. `prelude.chiral:92`, `:102`, `:139-161`; `fd.port:34`;
  `chacha.chiral:56`, `:150-155`; `RFC8439:576-577`, whose first word read little-endian
  is 3840405776; `findings.md:3583`, `:3585`, `:3587`, `:3591`; `author-calls.md:54`,
  `:546`, `:633`; `working-discipline.md:72`, `:110`; the arc's `:176-179`, `:267-273`;
  `ledger.md:534-535`; `catalog.md:711`; and the design's lines all hold, apart from the
  README span fixed below. The probe's `cc-u32` at offset 0 is `unpack-u32`
  (`chacha.chiral:43-46`), so step 1.4's fold is P1's.
- **Code-forces honesty.** The pass-set finding holds: `opt-tfns` maps `fold`
  (`compile-back.chiral:254`, called on both back entries at `:275` and `:394`), and the
  shipping `emit` (`compile-emit.chiral:394`, imported from `x64/emit` at `:14`) passes
  `x64-peep` (`x64/emit.chiral:12`). Each needle matches exactly once; `(def emit ` with
  its space excludes `emit-truthful` and `emit-param`. The SPEC reports the design's
  error and keeps the shape, and §5 names a `revisit` on the design. It is not silently
  fixed.
- **Plan sizing.** Two steps, neither touching `lib/` or `prog/`. The build rule is
  `build-new → test → promote` over the compiler's sources
  (`working-discipline.md:15-24`, `:67-68`), and `:72` gives everything else no
  ceremony, so a change confined to `tools/bench/` and `docs/benchmarks/` owes none.
- **Gate soundness.** No phase is consistent with requirement 3, which states no ratio
  (`emitted-speed-arc.md:271-273`), and with `author-calls.md:546`, which rules gates;
  nothing here is one. Stdin feeding is design Q3, and the interleaved round of four runs
  is Q5 on FD-93 §1's `PBBENCHSTAT:375`. Four mutants are named, each with a red set now
  derivable from the text.
- **Residue.** Every `E#` named is minted (`E263` to `E266`, `E280`, `E282`).

**FIX (applied in place, each marked ⚑ above).**
1. §2 and step 2: the README's last entry is `:37-40`, so the new entry goes after
   `:40`; the SPEC read `:36-39` and "after `:39`".
2. §2, the arena row: 5.78 GB is 69% of `MemTotal`, which fits; the row now says why
   it is not run.
3. Step 1.7: the run's inputs named, C by `<N> 0`, chirality by redirect from the count
   file.
4. §4, the mutants: a copy under the scratchpad resolves `ROOT` (`crypto-kernel.sh:15`)
   outside the tree, so every mutant read red for that alone and MP looked at nothing.
   The copy's `ROOT` is now pinned, and an unmutated control run comes first.
5. §4, MC: the red set's derivation, 3269521610 at `N = 1` and 0 at the even lengths.
6. §4, MN: `VECTOR` at `N = 1` added to its red set, the chirality side being 0.
7. §4, no phase: `:546` defers comparators to `:547`; the SPEC now says `:547` does not
   reach a comparator outside any gate.
8. §5: the revisit's sites counted (four, not three sentences), and the ledger check's
   "every length" added to it, since 1,000,000 blocks is C-only here.

**Not verified.** That the shipping binary is promoted from committed source (step
1.5's reason for reading `HEAD`) is uncited. No timing or build was run, and no
`git show HEAD:` was read; the needles were matched in the working tree.

**Next.** The session runs `python3 tools/pack/pack.py E281 --mark audited`; then the
build of step 1, after or before `E282`'s, one at a time.
