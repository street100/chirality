---
element: E215
slug: randomness-discipline-draw-happens-once
title: "**The randomness discipline: a draw happens once per identity through one linear cap, and everything below an identity is derived**"
design: arcs/parts/crypto-primitives-K18.md
status: audited
updated: 2026-11-22
---

# E215 SPEC: **The randomness discipline: a draw happens once per identity through one linear cap, and everything below an identity is derived**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/crypto-primitives-K18.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

**Restated 2026-11-22 by the SPEC audit (§6) against the design's revisit (CP-84,
`records/crypto-primitives.md:769`).** R1 is discharged: the roster sentence it
rested on (`docs/arcs/crypto-primitives-arc.md:219`) quotes no author, and the
design's Axis 1 holds with the generator below the cap on both rungs
(`docs/arcs/parts/crypto-primitives-K18.md:211`, `:391-403`). Steps 1 to 4 and 6
hold under either answer to `records/author-calls.md:829`; step 5 is written for
both answers and waits on that call, with `K33`. Where §3 and §6 differ, §6
governs. Nothing here is implemented before the author's memopts order lifts.

## 1. Deliverable

- **After this runs:** one native gate, `tools/test/entropy-law.sh` judged by
  `prog/gate-entropy-law.chiral`, refuses each breach of the design's five laws
  (`docs/arcs/parts/crypto-primitives-K18.md:282-296`): a crypto module whose import
  closure reaches `ports/file`, `ports/ports` or the entropy registry; an entropy
  cap closed twice, dropped, or duplicated through a record; a drawing caller with
  no `not-ready` arm; a draw reachable from a per-message, per-slot, per-hop or
  per-parcel position; a secret draw whose bytes leave custody's carrier as plain
  `Bytes`; and a key derived twice from one key that does not reproduce byte for
  byte.
- **Chosen shape:** Shape C with C2 (design §5, `:268-278`): one linear `Entropy`
  cap, a draw per identity, everything below an identity derived by `E206`'s
  `derive` and `K30`'s counter; a public draw returns `Bytes`, a secret draw
  returns only into `key-custody/KC17`'s opened key. One element, a gate
  (design §6, `:339-348`).
- **Non-goals:**
  - the crossing, its `getrandom` lowering with `GRND_NONBLOCK`, and the entropy
    registry: `native-protocol/N2` (`docs/arcs/native-protocol-arc.md:61`);
  - custody's linear carrier and `Secret`'s lowering: `key-custody/KC17`, GAP-31,
    `custody-executes/CU1` to `CU7` (`docs/arcs/key-custody-arc.md:298`);
  - the position declaration law 3 reads: `crypto-primitives/K33`;
  - the target's kernel conditions and entropy source (law 4's amendment, design
    Q8 and Q9): `crypto-primitives/K13`;
  - custody's per-open draw counts: the `key-custody` rows behind F44;
  - the randomness-stack document, a bank owed under `docs/banks/` (design `:418`),
    the big key at L2 (`key-custody/KC96`), and the four requirements on L3 (`:416`).

## 2. What the code forces

Probes this run, compiled with `bin/chirality check` in the run's scratch folder,
deleted after:

- **Q1.** `(data Box () (box (1 s Src)))` with `Src` a bare `porttype`, taken at
  quantity omega: refused, `load: function parameter of a linear type at quantity
  omega`. **Q1c.** The same `Box` at quantity 1 returned twice in a `Pair`:
  refused, `load: linear field fst`. The design's P3 row, where `Box` through
  `(-> Box (Pair Box Box))` compiled and ran, no longer holds: `E242` registers
  the record linear at load (`lib/module/loader.chiral:744`).
- **Q2.** A `Src` closed twice: refused, `load: linear binder usage mismatch`
  (`lib/typing/diag.chiral:393`). P3 holds.
- **Q3.** `DrawR` with `drawn` and `not-ready` arms, each threading the cap, cased
  with the `not-ready` arm omitted: refused, `load: non-exhaustive case`
  (`lib/typing/diag.chiral:487`).

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `docs/arcs/crypto-primitives-arc.md:219`, the roster row | the row's instruction, "deterministic derivation replaces a draw so `native-protocol/N2`'s crossing is spent once per identity", and Shape B (a userspace generator) improper (`:179-199`) | the author's two passages of 2026-11-18, verbatim, and the session's reading after them, which names "a seeded generator on the hot path". The row's ⚑ of 2026-11-22 (CP-84) marks that reading as quoting no author; the author's words name no generator in the drawing program and no hot path (design §7, `:373-389`) | agrees on Axis 1, the generator below the cap (design `:211`, `:403`); one fork, `records/author-calls.md:829`, which step 5 alone waits on (§6). ⚑ *SPEC audit: this row read **refuses** (R1)* |
| `lib/ports/clock.port:21-23`, `:32`, the result-sum cap pattern | a draw's crossing threads the cap through `drawn` and `not-ready` | the pattern stands; Q3 shows an omitted arm refused at load | agrees |
| `lib/typing/kernel.chiral:343`, `is-linear` | cited at `lib/surface/parse.chiral:705-707` (design `:75`) | the body moved to the kernel; a bare `porttype` is linear and relevant (Q2) | agrees; the design's citation drifted |
| `lib/module/loader.chiral:744`, `E242` | PRB-113: a record with a quantity-1 field lacks linearity (design `:76`, `:116`) | built; a record holding the cap is linear at load (Q1, Q1c) | agrees; the design's PRB-113 rows are stale |
| the import set, `enforcement/N53` (`docs/arcs/enforcement-arc.md:607`), `E331` | law 2 refuses a crypto module that imports `ports/file` or the registry | `import` installs nothing today: a name is in scope for every later form in the blob, whatever its module imports. A crypto module can call `open-rw` with no import of `ports/file`. `E331` (SPEC audited, unbuilt) makes the import set the scope | constrains: law 2 is a refusal only once `E331` lands (step 1) |
| `lib/ports/ports.chiral:31-40`, the façade | law 2 names `ports/file` | `ports/ports` imports `ports/file` (`:35`); a module importing the façade reaches the path crossing | constrains: the check runs over the import closure and names `ports/ports` (step 1) |
| `lib/crypto/*.chiral` | no crypto module reads entropy | six modules; their imports are `prelude/prelude`, `prelude/list`, `crypto/chacha`, `crypto/prim`, `crypto/shamir`. None reaches `ports/` | agrees; the import check passes today |
| `enforcement/N54` (`docs/arcs/enforcement-arc.md:608`), `exports-of` (`lib/module/loader.chiral:211`) | C2's secret draw is never plain `Bytes`; a public and a secret draw are distinct | every constructor leaves its module. Any module can build a `drawn` value from its own bytes, build custody's carrier from chosen bytes, or case it open | constrains: law 4's refusals hold only once `N54` keeps constructors (step 4) |
| `lib/capability/secret.chiral:21`, `:36`, `:41` | the secret kind's carrier is `KC17`'s opened key over `Secret` | `secret-seal` and `secret-reveal` are externs any importer calls, and do not lower (P5, unchanged). The module imports `ports/ports` (`:16`), so a crypto module that takes this carrier holds `ports/file` in its closure | constrains: step 4 waits on `KC17` and GAP-31, and on a carrier whose closure is port-free; `E246` step 7's `otk-draw` meets the same conflict from its side (§6) |
| `docs/elements/specs/E206-keccak-sponge-SPEC.md`, step 5 `derive` | `E206`'s `derive` at 24 rounds | SPEC `status: audited` (§7 there); `lib/crypto/` holds no sponge module. At its step 5 `derive` takes `E207`'s `DeriveUse`, returns 32 B, and takes `keyix`'s `Node`, an import cycle with `E216` that waits on `E216`'s SPEC (`:360`) | constrains: step 6 waits on `E206` step 5 and, through it, on `E216`'s SPEC | ⚑ *2026-11-22 (CP-91, the `E206` SPEC's revisit): `derive` is key-free, a `DeriveUse` label, bytes and context in and 32 B of `Bytes` out; `crypto/keyix` wraps it and the sponge imports no `keyix`; the wait on `E216`'s SPEC is dropped.*
| `docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md` | a derived key carries `K36`'s index | SPEC audited; places the index in `lib/crypto/keyix.chiral`; a root enters through `with-root`, its source deferred to `KC17` | agrees; step 6 reads a derived key through it |
| `lowering-and-emit/LE34`, `E243` steps 1 and 2 (`aff047bc`, `e81a2950`) | GAP-29: a concrete index does not lower (design `:78`) | landed; a def at a concrete type index lowers on the released binary | agrees; GAP-29 no longer bars `E214`'s index under step 6 |
| `docs/arcs/native-protocol-arc.md:61`, `N2` | the crossing and the registry exist before the gate binds | `open`, `unminted`, not started | constrains: steps 2 to 4 wait on `N2` |
| `crypto-primitives/K33`, `K30` (`docs/arcs/crypto-primitives-arc.md`) | `K33`'s position declaration; `K30`'s counter | both `designed`, unminted | constrains: step 5 waits on `K33` |
| `prog/gate-route.chiral:1-30`, `tools/test/route.sh`, `tools/test/judge.sh` | a gate on `E208`'s floor (design `:349`) | the pattern: a shell harness hands a native judge its inputs on stdin, the judge built by `judge_build` with the promoted binary, samples under `tools/test/samples/e<NNN>/` | agrees |
| `bin/chirality-resolve.sh`, `chirality_imports FILE` | an import check over the crypto modules | the provider lists a file's direct imports one per line | agrees; the harness hands the judge edges and the judge closes them |

- **Constraints carried into §3:** law 2 is computed over the import closure and
  names `ports/ports` beside `ports/file`; it is a refusal only once `E331` lands.
  Law 4's refusals need `N54`. Steps 2 to 4 wait on `N2`, step 4 on `KC17`, step 5
  on `K33`, step 6 on `E206`. ⚑ *SPEC audit (§6): step 5 also on `:829`, step 6 on `E216`'s SPEC, step 4 on a port-free carrier; step 1 reads imports with the s-expression reader.*
- **Refusals.** None stands. **R1, discharged 2026-11-22 by the design's revisit
  (CP-84).** R1 read the roster row's sentence "a seeded generator on the hot
  path" as refusing Axis 1. That sentence is a session's and quotes no author
  (design `:380`); the author's words put no generator in the drawing program.
  The revisit holds Axis 1 with the generator below the cap, the host kernel at
  rung 1 and chirality's own OS at rung 2 (`:211`, `:285`), and adds the stack as
  six layers, L0 noise to L5 derivation (`:405-418`). This element holds L4, the
  cap's crossing, and L5, and judges none of the four requirements it sets on
  L3 (`:416`), which sits below the cap. One fork is the author's, question 11
  (`:428-434`), registered at `records/author-calls.md:829`: whether a per-use
  position draws or derives. It bears on step 5 alone, written for both answers
  in §6. The routing words, read as `KC96`'s probe selector, sit below the cap;
  path selection joins the consumer table under both answers (`:420-426`).

**Which steps `:829` touches** (R1's table until 2026-11-22; CP-84 cleared its contested cells for steps 2 and 4).

| step | holds under either answer to `:829` | contested by `:829` |
|---|---|---|
| 1, import closure | yes: a crypto module holds no entropy under either | no |
| 2, cap linearity | yes: the crossing reaches the host kernel's generator at rung 1 and chirality's at rung 2 (`:285`); the cap is linear under both | no |
| 3, `not-ready` | yes: L3 refuses before it is seeded, a requirement on L3 (`:416`), and the crossing reports it | no |
| 4, public and secret kinds | yes: the seed the author's words free from random bytes is `KC96`'s region at L2, below the cap (`:387`) | no |
| 5, position | written for both: (a) law 3 whole; (b) per-use public draws admitted, secret draws refused (§6) | yes, which deny set lands |
| 6, derived reproduction | yes | no |

## 3. Change plan (ordered, commit-sized)

Every step touches `prog/` and owes the build rule. No step touches `lib/`: the
registry and its crossing are `N2`'s, the carrier `KC17`'s. Each step names the
property outside this element it rests on, so a revisit holds or amends it step by
step. A step whose property is absent waits; none substitutes a weaker check.

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same
> blob until two consecutive agree, a non-empty check before every `cmp`, a stop
> at `C4`. A comment-only edit counts.

### Step 1: the gate floor and law 2, the import closure ⚑ *SPEC audit: restated in §6; the judge parses imports itself and takes no edge from `chirality_imports`*
- **Rests on:** `E331` built (`enforcement/N53`); `E208`'s judge floor; nothing in `N2`.
- **Target:** new `tools/test/entropy-law.sh`, new `prog/gate-entropy-law.chiral`
  (entry `gate-entropy-law-main`), `tools/test/run-tests.sh` (one `run_phase` line
  at the next free number, beside phases 42 and 43).
- **Change:** the harness lists `lib/crypto/*.chiral`, walks each module's imports
  through `chirality_imports` to the closure, and hands the judge `mod <key>` and
  `edge <from> <to>` lines on stdin, on `prog/gate-route.chiral`'s pattern. The
  judge closes the edges and refuses, naming the module and the path, any crypto
  module whose closure holds `ports/file` or `ports/ports`. Rows: E1 the live tree
  passes with the closure printed; E2 a scratch `lib/` whose
  `crypto/chacha.chiral` imports `ports/ports` is refused through the façade.
- **Size:** M. Judge 50 to 70 lines, harness 30 to 40, unmeasured.

### Step 2: law 1's cap, linear at load
- **Rests on:** `N2`'s registry and its `porttype`; `E242` (built).
- **Target:** the judge; new fixtures `tools/test/samples/e215/cap-twice.chiral`,
  `cap-drop.chiral`, `cap-record.chiral`; the step 1 deny set.
- **Change:** the registry's key joins step 1's deny set. Three fixtures import the
  registry and are each refused at load with the line Q2, P3 and Q1c measured:
  the cap closed twice, the cap taken at quantity 1 and never used, the cap in a
  record returned twice. The crossing's semantics, kernel per draw (law 1) or a
  generator (R1), is not judged here.
- **Size:** S. Three fixtures of about 20 lines, 15 judge lines.

### Step 3: law 1's refusal, `not-ready`
- **Rests on:** `N2`'s crossing returning a sum with `drawn` and `not-ready`, the cap
  threaded through both (`docs/arcs/parts/crypto-primitives-K18.md:282-285`;
  FD-97, `GRND_NONBLOCK`).
- **Target:** the judge; fixtures `tools/test/samples/e215/no-arm.chiral`,
  `both-arms.chiral`.
- **Change:** `no-arm` cases a draw with `not-ready` omitted and is refused,
  `load: non-exhaustive case` (Q3); `both-arms` compiles to a non-empty ELF and
  runs, its exit the drawn length or the refusal code. The judge reads the
  registry's crossing signature from the source and refuses a crossing whose
  result is not a sum threading the cap.
- **Size:** S.

### Step 4: law 4, public and secret kinds
- **Rests on:** `N2` for the public kind; `KC17`'s opened key and GAP-31's lowering
  (`CU1` to `CU7`) for the secret kind; `N54` keeping constructors for both
  refusals.
- **Target:** the judge; fixtures `pub-draw.chiral`, `sec-plain.chiral`,
  `sec-forge.chiral`.
- **Change:** `pub-draw` draws 16 B as `Bytes` and runs. `sec-plain` takes a secret
  draw's value as `Bytes` outside custody and is refused. `sec-forge` builds a
  `drawn` result or custody's carrier from chosen bytes outside the defining
  module and is refused; it binds only once `N54` keeps constructors, and before
  that the step waits. A root's secret draw is 32 B in one call (law 4,
  KEGETRANDOM2:45).
- **Size:** M.

### Step 5: law 3, the position rule ⚑ *SPEC audit: restated in §6 for both answers to `:829`, path selection added*
- **Rests on:** `K33`'s position declaration; `records/author-calls.md:829` (`unreviewed`) for which deny set lands.
- **Target:** the judge; fixtures `per-open.chiral`, `per-parcel.chiral`.
- **Change:** `per-open` draws from an entry `K33` declares per-open and passes.
  `per-parcel` reaches a draw from an entry declared per-parcel and is refused,
  naming the entry and the path. The deny positions are the design's four
  (`:288-290`) unless the revisit amends them.
- **Size:** M.

### Step 6: law 5, a derived key reproduces ⚑ *SPEC audit: restated in §6; no published vector exists for `derive`*
- **Rests on:** `E206` step 5's `derive` (SPEC audited, waits on `E216`'s SPEC); `E214`'s index; `E216`'s `Node`. ⚑ *2026-11-22 (CP-91, the `E206` SPEC's revisit): `derive` is key-free, a `DeriveUse` label, bytes and context in and 32 B of `Bytes` out; `crypto/keyix` wraps it and the sponge imports no `keyix`; the wait on `E216`'s SPEC is dropped.*
- **Target:** the judge; fixture `derive-twice.chiral`.
- **Change:** derives one key twice from one fixed 32 B key under one label and
  context through `E214`'s index and requires the two byte-identical and equal to
  `E206`'s published vector. A drawn key's own reproduction is not checked (law 5,
  `:295-296`).
- **Size:** S.

## 4. Conformance gate

- **Baseline:** no phase. `lib/crypto/` reaches no `ports/` module; Q1c, Q2 and Q3
  refuse as above on the released binary.
- **Expected:** one phase, `entropy-law.sh`, green, its rows E1 and E2 after step 1
  and one row per fixture after each later step. Each row's refusal line is pinned.
- **Named phase:** `run_phase <next> "The randomness discipline (E215)"
  entropy-law.sh`, numbered at implement time.
- **Mutants, each run in `mode full` over a scratch `lib/`:** ⚑ *SPEC audit: seven added in §6, steps 2 and 4 had none*
  - M-IMP: `crypto/chacha.chiral` imports `ports/file`; E1 goes red (step 1).
  - M-FACADE: it imports `ports/ports`; E1 goes red through the closure (step 1).
  - M-REG: it imports the entropy registry; red (step 2).
  - M-BARE: the crossing returns bare `Bytes` without the cap; step 3's signature
    row goes red.
  - M-PARCEL: a per-parcel entry draws; step 5's row goes red.
  - M-DERIVE: `derive` absorbs the context before the label; step 6's row goes red.
- **Done when:** `entropy-law.sh` is green on the promoted binary, every mutant
  above is run and named red, and every step whose property was absent is listed
  as waiting with that property named.

## 5. Residue and links

- **Prior art.** FD-97 (`records/findings.md:3665`): `getrandom` with
  `GRND_NONBLOCK` the one refusing crossing, a kernel draw fresh across `fork`, the
  restore window. FD-98 (`:3680`): the credit, `POOL_READY_BITS`, the BSI seeding
  conditions. FD-94 (`:3600`): clocked cover against adaptive padding. No new
  query was run. Owed research, unpinned: FD-97 §4 (VM Generation ID beyond QEMU
  and Hyper-V, reachability without ACPI, a VM-fork signal to userspace, glibc's
  vDSO state, `/dev/random` under `O_NONBLOCK` from 5.6 to 6.10); NIST SP 800-90A,
  90B and 90C; the big-key and bounded-retrieval model (Bellare, Kane and
  Rogaway, CRYPTO 2016; Dziembowski, TCC 2006), owed by the row's notes and
  `KC96`.
- **Deliberately unbuilt:**
  - the crossing, the registry and the `getrandom` lowering: `native-protocol/N2`;
  - the secret carrier: `key-custody/KC17`, GAP-31, `custody-executes/CU1` to `CU7`;
  - kept constructors: `enforcement/N54`;
  - the import scope: `enforcement/N53`, `E331`;
  - the position declaration: `crypto-primitives/K33`;
  - the counter: `crypto-primitives/K30`;
  - kernel conditions and a target's entropy source: `crypto-primitives/K13`;
  - restored images: `key-custody/KC68`, `KC70`;
  - the big key: `key-custody/KC96`;
  - the randomness-stack document: a bank under `docs/banks/`, owed (design `:418`); this row holds L4 and L5;
  - requirement 4's text narrowed to derived keys: the arc (design Q10).
- **Follow-on:** the design's revisit against the row's 2026-11-18 notes ran
  (CP-84, `records/crypto-primitives.md:769`, AMEND) and discharged R1. Drift for that
  revisit: P3's record row and PRB-113 (design `:76`, `:116`) are closed by `E242`;
  GAP-29 (`:78`) by `E243` steps 1 and 2; `is-linear` moved to
  `lib/typing/kernel.chiral:343`; the mint packet's note that `catalog.md:664`
  carries the old evidence cell (`:362`) is stale, the cell now cites FD-97.
  Minted elements read: `E206`, `E207`, `E208`, `E212`, `E214`, `E216`, `E242`, `E243`, `E246`, `E331`.
- **Related:** [[arcs/crypto-primitives-arc]], [[arcs/native-protocol-arc]],
  [[arcs/key-custody-arc]], [[arcs/enforcement-arc]],
  `docs/arcs/parts/crypto-primitives-K18.md`,
  `docs/elements/specs/E206-keccak-sponge-SPEC.md`,
  `docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md`,
  `docs/elements/specs/E331-import-scope-SPEC.md`.

## 6. SPEC audit, 2026-11-22

`pipeline-audit` at SPEC level, bundle `pack.py E215 --audit spec`, read in the
working tree after `b6da9e6b`, against the design as CP-84 amended it
(`records/crypto-primitives.md:769`). **Verdict: PASS after 17 fixes.** Lines
1 to 256 keep their numbers: each fix there is restated inside its own lines or
marked ⚑. The restated steps below govern where §3 differs.

### Restated steps

**Step 1, law 2: the judge reads the imports itself.**
- **Rests on:** `E331` built (`enforcement/N53`); `E208`'s judge floor; nothing in `N2`.
- **Target:** as §3: `tools/test/entropy-law.sh`, `prog/gate-entropy-law.chiral`,
  one `run_phase` line.
- **Change:** the harness hands the judge `lib <dir>` and no edges. The judge
  reads every module file under that `lib/` (`.chiral` and `.port`, `MAP.md:11`,
  `:28`) by its own path, keyed by the root-relative path, and parses each with
  `read-all-str`, on `prog/gate-dep-seat.chiral:427`'s pattern. It takes the key
  of every top-level `import` form, with or without `E331`'s `carry`, closes the
  edges from every module whose key begins `crypto/`, and refuses, naming the
  module and the path, any closure that holds `ports/file` or `ports/ports`.
  No edge comes from `chirality_imports` (`bin/chirality-resolve.sh:108-121`):
  its grep reads only an import written on one line and closed after the key, so
  it misses a split form (Q4) and `E331`'s `(import "<key>" carry)`. No extent is
  read through `lib/evidence/blob-owner.chiral`, so PRB-235 does not reach it.
- **Rows:** E1, the live tree passes with each closure printed. E2, a scratch
  `lib/` whose `crypto/chacha.chiral` imports `ports/ports`, refused through the
  façade. E3, the same file with `(import` and `"ports/file")` on two lines,
  refused. E4, the judge's count of files read equals the harness's count of
  module files under the `lib/` it handed, and is non-zero, so a judge that read
  nothing is red.
- **The `E246` conflict, from this side.** `E246` step 7's `otk-draw` in
  `crypto/otk` takes custody's carrier, `lib/capability/secret.chiral`, which
  imports `ports/ports` (`:16`). Once `crypto/otk` imports it, E1 goes red. That
  red is law 2 holding. E1 is not narrowed to pass it; `key-custody/KC17` owes a
  carrier whose closure is port-free (`docs/elements/specs/E246-one-time-key-key-material-SPEC.md:395-397`).
- **Census:** no step adds a `crypto/` module (fixtures sit under
  `tools/test/samples/e215/`; E2 and E3 edit a scratch copy), so no guarantee
  line in `lib/crypto/keyguar.chiral` is owed (`E214` SPEC `:102`).
- **Size:** M. Judge 70 to 90 lines, harness 20 to 30, unmeasured.

**Step 2** stands as §3, with M-CAPDATA below. **Step 3** stands as §3; its
judge reads the registry's one file by path, outside `bo-read`. **Step 4**
stands as §3, and rests also on a custody carrier whose closure is port-free,
with M-SECPLAIN below.

**Step 5, law 3, written for both answers to `records/author-calls.md:829`.**
- **Rests on:** `K33`'s position declaration (`designed`, unminted); `:829`
  (`unreviewed`) for which deny set lands; step 2's registry key.
- **Target:** the judge; fixtures `per-open.chiral`, `per-parcel.chiral`,
  `per-ask.chiral` (path selection, design `:426`), and for answer (b)
  `per-parcel-pub.chiral` and `per-parcel-sec.chiral`.
- **Reach:** call edges from step 1's per-file parse, each top-level def to the
  names its body calls; an entry reaches a draw when that closure holds the
  registry's crossing.
- **Under (a), derive per use, the design as written:** `per-open` passes;
  `per-parcel` and `per-ask` each reach a draw and are refused, naming the entry
  and the path. The deny positions are the design's four (`:288-290`) and the
  route choice.
- **Under (b), per-use public draws:** `per-open` and `per-parcel-pub` pass, and
  `per-ask` passes on a public draw; `per-parcel-sec` reaches a secret draw from a
  per-parcel entry and is refused. Every per-use draw cases `not-ready` (step 3).
- **Waits:** the step lands once `:829` is ruled and `K33`'s declaration exists.
  No interim law 3 is built. If `K33`'s declaration lands as a census read
  through `bo-read`, the step inherits PRB-235 and waits also on
  `records/author-calls.md:830`.
- **Size:** M.

**Step 6, law 5.**
- **Rests on:** `E206` step 5: `derive` over `E207`'s `DeriveUse`, 32 B, taking
  `keyix`'s `Node`, which waits on `E216`'s SPEC for the import direction ⚑ *2026-11-22 (CP-91): superseded, see the note at `docs/elements/specs/E215-randomness-discipline-draw-happens-once-SPEC.md:81`.*
  (`E206` SPEC `:360`); `E214`'s index; `E216`'s `Node` and `derive-key`
  (`E214` SPEC `:178`).
- **Change:** the fixture enters one fixed root as `E214`'s rows enter one,
  derives one key twice through `derive-key` from one `Node` under one
  `DeriveUse` arm and one context, and requires the two byte-identical. Equality
  to SHAKE256 over the encoded input is `E206`'s check 6 (`E206` SPEC `:368`);
  this row reads that verdict by name, as outside gates do. §3's "published
  vector" is withdrawn: `E206` publishes none for `derive`, and its check compares
  against `sc-root` over literal label bytes and the input.
- **Size:** S.

### Gate additions

- **Baseline:** Q4 (below) loads, and `chirality_imports` lists only
  `prelude/prelude` for it.
- **Mutants added**, each run in `mode full`:
  - M-SPLIT: `crypto/chacha.chiral` imports `ports/file` split over two lines; E3 red (step 1).
  - M-CARRY: it imports `(import "ports/ports" carry)`; E1 red (step 1, once `E331` parses `carry`).
  - M-CAPDATA: the scratch registry declares the cap as a `data` with an ω field; `cap-twice` compiles and its row goes red (step 2).
  - M-SECPLAIN: the secret crossing returns `Bytes`; `sec-plain` compiles and its row goes red (step 4).
  - M-ASK: under (a), `per-ask` draws; its row goes red (step 5).
  - M-SECUSE: under (b), a per-parcel secret draw is admitted; `per-parcel-sec`'s row goes red (step 5).
  - M-REPRO: the fixture's second `derive-key` takes a second context; the reproduction row goes red, so the row compares bytes (step 6). `derive` is a pure `->` def and no edit to it makes two calls differ; M-DERIVE convicts it through check 6's verdict.

### The charter

1. **Citation truth.** Resolved at source: the design's `:211`, `:282-296`,
   `:373-389`, `:391-403`, `:405-418`, `:420-426`, `:428-434`; the roster row
   `docs/arcs/crypto-primitives-arc.md:219`, its CP-84 ⚑ present;
   `records/author-calls.md:829` (`unreviewed`) and `:830`; CP-84 at
   `records/crypto-primitives.md:769`; `native-protocol/N2` `open`, not started
   (`docs/arcs/native-protocol-arc.md:61`); `N53` `specced`, `E331`, and `N54`
   `open`, unminted (`docs/arcs/enforcement-arc.md:607`, `:608`); `K30` and
   `K33` `designed`, unminted; `lib/module/loader.chiral:744`, `:211`;
   `lib/typing/kernel.chiral:343`; `lib/typing/diag.chiral:393`, `:487`;
   `lib/ports/clock.port:21-23`, `:32`; `lib/ports/ports.chiral:35`;
   `lib/capability/secret.chiral:16`, `:21`, `:36`, `:41`; FD-94, FD-97, FD-98
   at `records/findings.md:3600`, `:3665`, `:3680`; `E243` steps 1 and 2 at
   `aff047bc`, `e81a2950`. Drift fixed: the roster row, `E206`'s and `E214`'s
   status, `E206`'s `derive` surface and its wait on `E216`'s SPEC, and R1 with
   its table, the lines CP-84 listed (`:16-23`, `:72`, `:93-105`, `:112`,
   `:114-115`, `:183`, `:242`, `:245`). `lib/crypto/` now holds `chacha`,
   `keccak-p`, `poly1305`, `prim`, `shamir`, `shamir-refresh`; their imports are
   still the five §2 names, and none reaches `ports/`.
2. **Code-forces honesty.** Re-run on the released binary with `bin/chirality
   check`: Q1 refused, "function parameter of a linear type at quantity omega";
   Q1c refused, "linear field fst"; Q2 refused, "linear binder usage mismatch";
   Q3 refused, "non-exhaustive case". New, **Q4**: a root with `(import` and
   `"ports/file")` on two lines checks OK, and `chirality_imports` lists only
   `prelude/prelude` for it. The resolver's grep and the loader's reader disagree
   on one input, so step 1 takes no edge from the grep (FIX). No shape was
   re-decided: Axis 1 and C2 stand as the design holds them.
3. **Plan sizing.** Each step is one commit. Every step touches `prog/` or
   `tools/test/` and carries the build rule; none touches `lib/` or the
   compiler's closure. Step 5 is two branch forms of one commit, and one lands.
4. **Gate soundness.** Steps 2 and 4 named no mutant (FIX, M-CAPDATA and
   M-SECPLAIN). Step 1's edges came from a reader that misses two import forms
   (FIX, E3, E4, M-SPLIT, M-CARRY). Step 6 aimed at a vector that does not exist
   (FIX). Step 5 had no route-choice row (FIX, M-ASK) and no answer-(b) row (FIX,
   M-SECUSE).
5. **Residue.** Every `E#` named is minted: `E206`, `E207`, `E208`, `E212`,
   `E214`, `E216`, `E242`, `E243`, `E246`, `E331`. `N2`, `N53`, `N54`, `K30`,
   `K33`, `K13`, `KC17`, `KC68`, `KC70` and `KC96` are rows, named as rows.

### Residue added

- The design's law 2 (`:286`) names `ports/file` alone; it owes `ports/ports`
  beside it (CP-84's owed list). Step 1 checks both.
- `bin/chirality-resolve.sh:108-121` and the loader read import forms
  differently (Q4), the attack-position bank's two-readers class. Once `E331`
  makes an import the scope, a split or carried import is one the blob builder
  does not follow. No row holds it; it is owed a home.
- `records/lenses/gaps.md` still reads GAP-29 `open` (`:399`) while §2 records
  `E243` steps 1 and 2 landed.
- Step 5's reach is named call edges. A draw reached through a function value
  passed into a per-use entry is not an edge; whether a closure can hold the
  quantity-1 cap is unprobed, and the implement run measures it before step 5
  lands. If one can, the step owes a row for it.
- Prior art: FD-97, FD-98, FD-212, as the design cites them. No query run.
  Owed, unpinned: SP 800-90A/B/C, Fortuna, the kernel's key erasure, FD-97 §4.

### The status

`audited`. The `design-to-spec` rule sets `blocked` where the code refuses the
chosen shape and the design has not answered. CP-84 answered R1, and no
refusal stands. `records/author-calls.md:829` is an author-tier question, and
this run does not answer it. It is the design's question 11, registered, and it
bears on one step. That step is written for both answers, each with its rows and
its mutant, and lands only once the call is ruled. Five steps hold under either
answer. Under the audit charter that is a named wait, and no FLAG blocks: the
same standing `E206` holds with its question 17 open to the author's veto
(`E206` SPEC §7). A ruling for (a) or (b) selects step 5's branch with no
re-audit; a ruling that wants another deny set is a revisit trigger here.
