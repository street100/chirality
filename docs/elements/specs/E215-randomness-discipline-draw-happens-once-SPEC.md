---
element: E215
slug: randomness-discipline-draw-happens-once
title: "**The randomness discipline: a draw happens once per identity through one linear cap, and everything below an identity is derived**"
design: arcs/parts/crypto-primitives-K18.md
status: blocked
updated: 2026-11-22
---

# E215 SPEC: **The randomness discipline: a draw happens once per identity through one linear cap, and everything below an identity is derived**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/crypto-primitives-K18.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

**Blocked on a design revisit (§2, R1).** The roster row's notes of 2026-11-18
(`docs/arcs/crypto-primitives-arc.md:219`) postdate the design (`updated:
2026-10-04`) and state a primitive the design's call refuses: a seeded generator
on the hot path, reseeded by the big key (`key-custody/KC96`). The plan below is
written against the design as audited. Each step says whether it holds under
both the design and the row's notes, so the revisit can keep the steps that hold
and amend the rest. Nothing here is implemented before the author's memopts order
lifts.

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
  - the randomness-stack document and the big key the row's 2026-11-18 notes owe:
    this row after the revisit, and `key-custody/KC96`.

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
| `docs/arcs/crypto-primitives-arc.md:219`, the roster row | the row's instruction, "deterministic derivation replaces a draw so `native-protocol/N2`'s crossing is spent once per identity", and Shape B (a userspace generator) improper (`:179-199`) | three notes of 2026-11-18. The first owes a document of the randomness stack as layers: physical noise, conditioning (SP 800-90B), a seeded ChaCha20 DRBG (SP 800-90A/C), each consumer. The second and third record the author asking for "a randomness primitive optimized enough to just be the under the hood", and the session's reading: noise and conditioning feed a seeded generator on the hot path, `KC96` reseeds it on a schedule and on every event that could duplicate state, and routing takes randomness "beforehand" | **refuses** (R1) |
| `lib/ports/clock.port:21-23`, `:32`, the result-sum cap pattern | a draw's crossing threads the cap through `drawn` and `not-ready` | the pattern stands; Q3 shows an omitted arm refused at load | agrees |
| `lib/typing/kernel.chiral:343`, `is-linear` | cited at `lib/surface/parse.chiral:705-707` (design `:75`) | the body moved to the kernel; a bare `porttype` is linear and relevant (Q2) | agrees; the design's citation drifted |
| `lib/module/loader.chiral:744`, `E242` | PRB-113: a record with a quantity-1 field lacks linearity (design `:76`, `:116`) | built; a record holding the cap is linear at load (Q1, Q1c) | agrees; the design's PRB-113 rows are stale |
| the import set, `enforcement/N53` (`docs/arcs/enforcement-arc.md:607`), `E331` | law 2 refuses a crypto module that imports `ports/file` or the registry | `import` installs nothing today: a name is in scope for every later form in the blob, whatever its module imports. A crypto module can call `open-rw` with no import of `ports/file`. `E331` (SPEC audited, unbuilt) makes the import set the scope | constrains: law 2 is a refusal only once `E331` lands (step 1) |
| `lib/ports/ports.chiral:31-40`, the façade | law 2 names `ports/file` | `ports/ports` imports `ports/file` (`:35`); a module importing the façade reaches the path crossing | constrains: the check runs over the import closure and names `ports/ports` (step 1) |
| `lib/crypto/*.chiral` | no crypto module reads entropy | six modules; their imports are `prelude/prelude`, `prelude/list`, `crypto/chacha`, `crypto/prim`, `crypto/shamir`. None reaches `ports/` | agrees; the import check passes today |
| `enforcement/N54` (`docs/arcs/enforcement-arc.md:608`), `exports-of` (`lib/module/loader.chiral:211`) | C2's secret draw is never plain `Bytes`; a public and a secret draw are distinct | every constructor leaves its module. Any module can build a `drawn` value from its own bytes, build custody's carrier from chosen bytes, or case it open | constrains: law 4's refusals hold only once `N54` keeps constructors (step 4) |
| `lib/capability/secret.chiral:21`, `:36`, `:41` | the secret kind's carrier is `KC17`'s opened key over `Secret` | `secret-seal` and `secret-reveal` are externs any importer calls, and do not lower (P5, unchanged) | constrains: step 4 waits on `KC17` and GAP-31 |
| `docs/elements/specs/E206-keccak-sponge-SPEC.md`, step 5 `derive` | `E206`'s `derive` at 24 rounds | SPEC `status: blocked`; `lib/crypto/` holds no sponge module | constrains: step 6 waits on `E206` |
| `docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md` | a derived key carries `K36`'s index | SPEC draft; places the index in `lib/crypto/keyix.chiral`; a root enters through `with-root`, its source deferred to `KC17` | agrees; step 6 reads a derived key through it |
| `lowering-and-emit/LE34`, `E243` steps 1 and 2 (`aff047bc`, `e81a2950`) | GAP-29: a concrete index does not lower (design `:78`) | landed; a def at a concrete type index lowers on the released binary | agrees; GAP-29 no longer bars `E214`'s index under step 6 |
| `docs/arcs/native-protocol-arc.md:61`, `N2` | the crossing and the registry exist before the gate binds | `open`, `unminted`, not started | constrains: steps 2 to 4 wait on `N2` |
| `crypto-primitives/K33`, `K30` (`docs/arcs/crypto-primitives-arc.md`) | `K33`'s position declaration; `K30`'s counter | both `designed`, unminted | constrains: step 5 waits on `K33` |
| `prog/gate-route.chiral:1-30`, `tools/test/route.sh`, `tools/test/judge.sh` | a gate on `E208`'s floor (design `:349`) | the pattern: a shell harness hands a native judge its inputs on stdin, the judge built by `judge_build` with the promoted binary, samples under `tools/test/samples/e<NNN>/` | agrees |
| `bin/chirality-resolve.sh`, `chirality_imports FILE` | an import check over the crypto modules | the provider lists a file's direct imports one per line | agrees; the harness hands the judge edges and the judge closes them |

- **Constraints carried into §3:** law 2 is computed over the import closure and
  names `ports/ports` beside `ports/file`; it is a refusal only once `E331` lands.
  Law 4's refusals need `N54`. Steps 2 to 4 wait on `N2`, step 4 on `KC17`, step 5
  on `K33`, step 6 on `E206`.
- **Refusals.** **R1: the roster row refuses the design's Axis 1 call.** The
  design finds a userspace generator improper because it buys nothing at a
  per-identity rate and repeats under a fork without exec and a restored image
  (`:197-199`), states "No generator state exists in userspace" (`:209-210`), and
  has every draw cross to the kernel (law 1, `:282-285`). The row now names a
  seeded generator on the hot path with reseeds from `KC96` on fork and restore,
  a routing consumer drawing ahead of use that the consumer table (`:247-264`)
  lacks and law 3 (`:288-290`) may refuse, and a layered-stack document this row
  owes and the design does not hold. Under the build rule this SPEC does not pick
  between them. A `revisit` on `docs/arcs/parts/crypto-primitives-K18.md`, with
  the row's 2026-11-18 notes as trigger, owes the call. Whether the author's
  words select a userspace generator on the hot path is a reading of the author,
  which the revisit or `reconcile` settles and this run does not.

**Which steps R1 touches.**

| step | holds under the design and under the row's notes | contested by R1 |
|---|---|---|
| 1, import closure | yes: a crypto module holds no entropy under either | no |
| 2, cap linearity | yes: a generator's cap is linear for the same reason | the registry's crossing semantics only (kernel per draw, or generator) |
| 3, `not-ready` | yes: an unseeded generator refuses as the kernel does | no |
| 4, public and secret kinds | yes, unless the revisit moves the seed's source: the row's third note records the author doubting that the seed must be random bytes | the seed's source |
| 5, position | no | yes: routing drawing ahead of use, and a generator read on the hot path, meet law 3 |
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

### Step 1: the gate floor and law 2, the import closure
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

### Step 5: law 3, the position rule
- **Rests on:** `K33`'s position declaration; R1's revisit.
- **Target:** the judge; fixtures `per-open.chiral`, `per-parcel.chiral`.
- **Change:** `per-open` draws from an entry `K33` declares per-open and passes.
  `per-parcel` reaches a draw from an entry declared per-parcel and is refused,
  naming the entry and the path. The deny positions are the design's four
  (`:288-290`) unless the revisit amends them.
- **Size:** M.

### Step 6: law 5, a derived key reproduces
- **Rests on:** `E206`'s `derive` (SPEC blocked); `E214`'s index.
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
- **Mutants, each run in `mode full` over a scratch `lib/`:**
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
  - the randomness-stack document: this row, after R1's revisit;
  - requirement 4's text narrowed to derived keys: the arc (design Q10).
- **Follow-on:** a `revisit` of `docs/arcs/parts/crypto-primitives-K18.md` against the
  row's 2026-11-18 notes (R1), before this SPEC is audited. Drift for that
  revisit: P3's record row and PRB-113 (design `:76`, `:116`) are closed by `E242`;
  GAP-29 (`:78`) by `E243` steps 1 and 2; `is-linear` moved to
  `lib/typing/kernel.chiral:343`; the mint packet's note that `catalog.md:664`
  carries the old evidence cell (`:362`) is stale, the cell now cites FD-97.
  Minted elements read: `E206`, `E208`, `E212`, `E214`, `E242`, `E243`, `E331`.
- **Related:** [[arcs/crypto-primitives-arc]], [[arcs/native-protocol-arc]],
  [[arcs/key-custody-arc]], [[arcs/enforcement-arc]],
  `docs/arcs/parts/crypto-primitives-K18.md`,
  `docs/elements/specs/E206-keccak-sponge-SPEC.md`,
  `docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md`,
  `docs/elements/specs/E331-import-scope-SPEC.md`.
