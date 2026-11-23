---
element: E414
slug: nonce-cell-under-each-key
title: "**The nonce cell: under each key either keyed mode seals with, the session value is handed out once and no seal names it**"
design: arcs/parts/crypto-primitives-K30.md
status: draft
updated: 2026-11-22
---

# E414 SPEC: **The nonce cell: under each key either keyed mode seals with, the session value is handed out once and no seal names it**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/crypto-primitives-K30.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

## 1. Deliverable

- **After this runs:** a registry `lib/ports/nonce.port` declares three bare porttypes and
  seven crossings over a counter cell and a failure cell held in the runtime's private
  arena, and `lib/crypto/nonce-cell.chiral` wraps them in linear records indexed by an
  open's `KeyIx` and a `NonceMode`. Each sending open hands its callback a key and a cell
  at a fresh rigid index; each `nonce-next` hands out the next 64-bit value once as a
  token; `nonce-take-chacha` and `nonce-take-duplex` read a token's value as 8 B
  little-endian and consume it. A receiving open hands its callback a key and a failure
  cap, and no cell. Phase 202's native judge runs the routines through a hand-TAL subject
  and the module through source fixtures, with a run mutant per row.
- **Chosen shape:** Shape C with R2, as the audit settled it: the token a linear record
  over a bare porttype, indexed by open and mode, its constructor kept by `enforcement/N54`
  (`docs/arcs/parts/crypto-primitives-K30.md:600-614`, FIX 3, FIX 6); three kinds of open,
  the epoch open taking its 16 B from its one drawing caller (`:649-664`, FIX 9, FIX 10);
  R2 ruled at `records/author-calls.md:682`, the cap's 2^-50 at `records/author-calls.md:683`.
  Not re-argued.
- **Non-goals:** the seal entries that spend a token (`E244` step 4, `E246` steps 4 and
  5); the epoch's frame on air, the replay window and the receiver's recovery (`K47`); the
  draw itself (`E215`, `native-protocol/N2`); the seal at rest and its derived nonce
  (`key-custody/KC15`, `records/author-calls.md:736`); which key seals a parcel and which
  parent derives it (`K35`, requirement 7); a chain of child opens deeper than one level
  (§5); `chacha-xor`'s caller-named nonce (`E253` step 4, `enforcement/N91`).

## 2. What the code forces

Read 2026-11-22 at `324a7b04`; `bin/chirality-bin` sha256 `5682ca7b0891…`. Seventeen
scratch probes ran one at a time through `bin/chirality run` at 512 MB, peak 22 MB. Four
are the audit's, re-run here: probe 4 (exit 3), probe 7 (`load: type mismatch`), probe 9
(exit 3), probe 10 (`load: function parameter of a linear type at quantity omega`). Their
sources and this run's thirteen sit in the session scratch (`k30-audit/`, `e414-spec/`),
unarchived. Each declares its own `KeyIx`, `Key` and `NonceMode` in `E214`'s form, with
`Fd` minted by `adopt-fd` standing in for the raw handle, as the audit's probe 4 did.

| probe | the program | the loader |
|---|---|---|
| 11 | a duplex open's token handed to an entry typed `(NonceTok i nm-chacha)` | `load: type mismatch` |
| 12 | probe 11 with a ChaCha open: open, next, take, close; the `next-end` arm closing a `CellDead` | runs, exit 3 |
| 13 | one token cased once and spent twice, both results used | `load: field binder usage mismatch` |
| 13b | probe 13 with the second spend replaced by a pure call | runs, exit 7 |
| 14 | a def taking `(NonceTok i nm-chacha)` at ω | `load: function parameter of a linear type at quantity omega` |
| 16 | a `CellDead` handed to `nonce-next` | `load: type mismatch` |
| 17 | a `CellDead` cased and rebuilt as a live `NonceCell` | runs, exit 3 |
| 18 | a parent open giving `(Node j)` and a cell at `nm-parent`; its token spent by a child open whose callback seals | runs, exit 3 |
| 18a | probe 18's definitions alone | runs, exit 3 |
| 19 | a child open handed a `Node` at `a` and a parent token at `b` | `load: type mismatch` |
| 20 | a `FailCap` handed where a seal takes a token | `load: type mismatch` |
| 21 | an open generic in `(w m NonceMode)`, its runtime mode cased for a context byte, called at `nm-chacha` with a ChaCha callback | runs, exit 3 |
| 22 | probe 21 called at `nm-duplex` with the same callback | `load: type mismatch` |

Probe 13's first draft bound an unused `<-` result and failed `let binder usage
mismatch` on its twin as well, so it was rewritten; probe 18's first draft bound the
child open's `I64` result by `<-` before a second effect and failed the same way, and
loads with the child open in tail position. Neither failure is this element's.

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| the runtime, `MAP.md:126` | "the cell in the runtime", a C side | the tree holds no C runtime: the C target was dropped (`MAP.md:59`) and `find lib prog -name '*.c'` prints nothing. A crossing's far side is a hand-TAL `TIFn` in `lib/lowering/tal/sys.chiral` appended to `sys-lib` (`:3657-3707`), routed by one row of `lib/lowering/tal/crossing-wraps.chiral` (`:22-77`), from which `sys-bindings` is derived (`:6-8`) | constrains: the cell's routines are `TIFn`s; their cost is §3 step 1's |
| a new crossing's cost | three or four TAL functions (`docs/arcs/parts/crypto-primitives-K30.md:326-330`) | `E392`, the last element to add crossings, paid per crossing one `extern` line, one `TIFn`, one `crossing-wraps` row, and per element a compiler build at `C2 == C3` with Phases 25, 58 and 61 re-pinned, since `native-lib ++ link-lib` reaches every image (`lib/ports/fd.port:8-11`; `docs/elements/specs/E392-every-extern-tree-calls-on-SPEC.md:73-74`, `:269-281`). A bare porttype needs no carrier edit: a latom enters the kind map as `nt-data X nil` (`lib/lowering/compile-front.chiral:59-62`). An identity discharge needs no `TIFn`: `adopt-fd` lowers to `nb-id` through `prim2lib-table` (`lib/lowering/tal/erase.chiral:166`) | constrains: seven crossings, six `TIFn`s and one `nb-id` row; the build owes `C2 == C3` and the three re-pins |
| the cell's storage | private runtime memory, never `MAP_SHARED` (`docs/arcs/parts/crypto-primitives-K30.md:730`) | `ti-bnew` allocates a byte cell in the arena (`lib/lowering/tal/ir.chiral:29`), reserved `MAP_PRIVATE\|MAP_ANONYMOUS` (`lib/lowering/compile-emit.chiral:90`); `nb-cell-i64` and `nb-cell-put-i64` read and write a full 64-bit word little-endian at a byte offset, two's complement by wrapped arithmetic (`lib/lowering/tal/bytes.chiral:386-391`, `:433-437`), and already sit in `native-lib` | agrees: a counter cell is an 8 B arena cell, a failure cell 24 B; no routine issues `ti-sys`, so no `sys-row` (H7) and no syscall crosses this port |
| equality at the word's top | the counter refused at 2^64 − 1 at full width (`docs/arcs/parts/crypto-primitives-K30.md:692`, `:725`) | `op-eqi` exists, true at tag 0 (`lib/lowering/tal/sys.chiral:873`); `op-lti` is signed | agrees: the routine tests the stored word against −1 by `op-eqi`, so 0 to 2^64 − 2 are handed out and no unsigned compare is needed |
| the token's runtime word | a token carries its value | `Fd` is its integer at run time and `adopt-fd` lowers to `nb-id` (`lib/ports/fd.port:26-27`) | agrees: `RawTok` is the counter's word; `next` allocates nothing per token, and the take is the `nb-id` peel |
| the token index | a record indexed by `KeyIx` and `NonceMode` over a bare porttype (`docs/arcs/parts/crypto-primitives-K30.md:600-614`) | loads, lowers and refuses a cross-index spend (probes 4, 7); refuses a cross-mode spend at a concrete arm (probes 11, 12); refuses a second spend (probes 13, 13b) and an ω binder (probes 10, 14) | agrees |
| the mode at the open | each open names its mode and puts its byte in `derive`'s context (`:621-630`) | `(w m NonceMode)` carries the mode both at run time and in the cell's type, and a callback at the other arm is refused (probes 21, 22) | agrees: one generic def per sending kind |
| the stopped arms | the stopped arm returns the handle for its close (`:729`) | a dead handle typed apart from a live one is refused at `next` (probe 16); rebuilt as live it loads (probe 17) | constrains: `CellDead` and `CapDead`, kept by `N54` with the rest; the runtime refuses a dead cell as well (§3 step 1), so probe 17's window refuses at run time |
| the close | the close zeroes the cell (`:729`) | the cell holds a counter and no key byte (`:619-620`, FIX 5); a zeroed counter word reads as a fresh cell at 0 | constrains: close writes the refusing state, −1 into a counter cell and the cap into a failure cell, so a stale handle reaching a routine meets the end. Owed to the design's next revisit |
| the child open's parent | "a key derived from a parent key with a parent token's value in its derivation context" (`:477-481`) | a `Key` never feeds a derivation: `derive-key` and `derive-node` take a `(Node i)` (`docs/elements/specs/E216-derivation-hierarchy-key-held-by-SPEC.md:176-177`), and `crypto/keyix` keeps `key` (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:166-167`), so this module builds no `Key` itself. A parent token must sit at its `Node`'s index, and no open in the design hands out a `Node` beside a cell | constrains: a parent form of the epoch open hands its callback `(Node j)` and a cell at a third arm, `nm-parent`, whose tokens a child open alone accepts (probes 18, 19). The arm keeps a parent's values out of every seal by type. Owed to the design's next revisit |
| the epoch's length | 16 B (`:475`) | the open's result is the callback's `R` (`with-root`'s form, `docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:183`), which leaves no arm for a refusal | constrains: `epoch-of` checks the length once and returns an `Epoch` or the length; the opens take an `Epoch`. The received parent value is `PVal`, the same form at 8 B |
| the duplex cap per tag | 2^14 at an 8 B tag, 2^78 at 16 B (`docs/arcs/parts/crypto-primitives-K30.md:442-443`) | `FailCap` carries no tag length, and no type ties the open's τ to the verifying entry's `x-seal t` (`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:197`) | constrains: every duplex failure cap is 2^14, the cap at `t64`, the smaller of `TagLen`'s two arms (`docs/elements/specs/E207-domain-separator-SPEC.md:94`). A τ passed by value and mismatched at the verifier would void the cap; 2^14 under a 16 B tag stops a key sooner than its bound requires and admits no forgery the bound does not. The ChaCha cap is `⌊2^53/(ℓ_m+1)⌋` with `ℓ_m` stored in the cell and enforced by the admit |
| the ChaCha cap's input | `ℓ_m`, the profile's longest accepted message (`:444-447`) | no profile type exists; a cap computed from a passed `ℓ_m` holds only if no longer message is verified | constrains: the receiving ChaCha open takes `ℓ_m` in 16 B blocks and stores it; `nonce-admit-chacha` refuses a message above it before any verification. Any `ℓ_m` is then sound |
| the module's category | `crypto/otk`'s category "restated under the form `K30`'s SPEC gives the crossing" (`docs/elements/specs/E246-one-time-key-key-material-SPEC.md:89`) | `crossings-of` counts a module's own `extern` charges alone; "a def that CALLS a crossing has not bound one" (`lib/module/loader.chiral:217-221`), and the fence reads that list (`:301-303`) | agrees: the externs bind in `ports/nonce`; `crypto/nonce-cell` declares `(cat C) (alt upper)`, typed over a runtime cell it governs (`docs/definitions/axis-typeability.md:25-29`); `crypto/otk` keeps `(cat A)` and owes no restatement |
| the façade | not stated | `ports/ports` imports every registry for its importers (`lib/ports/ports.chiral:12-24`), and `E215` step 1 refuses a crypto module whose closure reaches `ports/ports` (`docs/elements/specs/E215-randomness-discipline-draw-happens-once-SPEC.md:135-141`) | constrains: `ports/nonce` imports `prelude/prelude` alone and stays off the façade, so naming the raw crossings takes an explicit import that `N91` can list |
| `E214`'s census | not stated | an indexed type other than a key is an indexed output owing a send and a receive exit, and a def naming one must return an indexed type, `Unit`, `Wire` or a binder (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:263-275`) | constrains: the nonce records are neither keys nor outputs, and the takes return `Bytes`. `E214`'s census owes them a class of their own, indexed handles with no exits and the two takes counted as readers of public bytes; whichever of this step 2 and `E214` step 5 lands second carries C6's row |
| the compiler's closure | the module is outside it | `chirality_blob_file "lib:prog" prog/compiler.prog \| grep -c '(module crypto/'` printed 0 (`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:69`) | agrees: step 2 owes no generations; step 1 does |
| the gate's phase | a phase of its own | `run_phase` lines reach 197 (`tools/test/run-tests.sh:447`); phases 190 to 199 and 201 are claimed in tracked text; `phase 202` occurs nowhere under `docs/`, `records/`, `tools/`, `lib/` or `prog/` | constrains: Phase 202, re-grepped at step 0 |
| the fork | no cell crosses a fork (`docs/arcs/parts/crypto-primitives-K30.md:290`, Q5) | the one forking crossing runs no surface code in the child (`lib/lowering/tal/sys.chiral:854-866`, as the audit read it); an arena cell is copied by any fork | agrees for today; a limit with its end (§5) |

- **Constraints carried into §3:** six `TIFn`s and one peel; `C2 == C3`; Phases 25, 58,
  61 re-pinned; the refusing close; `CellDead` and `CapDead`; the parent form and
  `nm-parent`; `Epoch` and `PVal`; the duplex cap at 2^14; `ℓ_m` stored and admitted;
  `(cat C)`; off the façade; `E214`'s census class; Phase 202.
- **Refusals:** none. The parent form and the third arm are what `E216`'s rule that only
  a `Node` derives makes of the design's "parent key"; the shape stands.

### Prior art

RFC 8439's counter rule and its constant-first layout (RFC8439:996-1006), the ChaCha20
nonce words read little-endian (RFC8439:424-427), Keyak's SUV rule (KEYAKV2:173-174,
KEYAKV2:101), FD-95 §1 and §2 and FD-102 §3 for the caps (`records/findings.md:3633`,
`:3635`, `:3768`), FD-128 for the seal at rest (`records/findings.md:4266`), and CWE 323's
pinned incident, a nonce reused "when an object is cloned" (CVCWECSV:281), which the
linear token answers. This run queried `records/findings.md` headings for `fork`, `wipe`,
`madvise` and `counter`: no row prices a counter cell across a fork. How published
libraries keep a counter from a forked child (Linux `MADV_WIPEONFORK` among them) is
unpinned and owed research to the row that names a fork (§5). The fresh index per open
is `E214`'s own callback form, so the state-threads precedent the design named stays
unleaned on.

## 3. Change plan (ordered, commit-sized)

Memopts lands first: nothing here is implemented until the memopts track finishes, as
every crypto SPEC in the wave states. Builds and suite runs go to shredtower through
`tools/contain/remote.sh`, from a worktree of HEAD carrying this element's edits alone,
and land one at a time under the lock (`records/author-calls.md:828`).

**The order across elements.** The corrected order of the crypto path is `E253` step 1;
`N53` and `N54`; `E246` steps 1 and 2; `N91`; `E246` step 3; `E246` steps 4 and 5; `K58`'s
part 5 (`docs/arcs/parts/crypto-primitives-K58.md:778-913`); `E253` step 4. This
element's steps sit in it so:

| step | waits on `N53`, `N54`, `N91` | place |
|---|---|---|
| 1, the port and the routines | none | any time after memopts; it touches no crypto module |
| 2, the module, the opens, the fixtures | none | after step 1 and after `E207`, `E214` steps 1 and 2, `E216` step 2 and `E206` step 5; may land before `N53` |
| 3, the keep and the reach | all three | after `N91`, beside or before `E246` step 3; before `E246` steps 4 and 5, which spend the token and the cap |

**The window.** From step 2 until step 3 lands, typed code that keeps to the exported
opens, `nonce-next` and the takes cannot spend a token twice (probe 13), under another
open's key (probe 7), under the other mode (probe 11), across opens (`k30-audit` probe 6),
or copy a cell (probe 10). Three doors stay open, each named with what closes it:

| door | measured | closed by |
|---|---|---|
| a token, cell, dead cell or cap built or cased by an importer at any index (`ntk`, `ncl`, `cdead`, `fcap`, `capdead`) | probes 9, 17 | `N54` keeping them, with `N53` so the keep reaches later extents |
| the raw crossings named by any module that imports `ports/nonce`, so a second cell sits under one key | by construction: any import reaches an export (`lib/module/loader.chiral:211`) | `N91`: `ports/nonce` names `crypto/nonce-cell` and the gate's identities |
| `open-epoch` or `open-epoch-parent` called twice with one `Epoch` | by construction: an `Epoch` is ω | `N91`'s importer list or `N54`'s kept def, the reach the drawing caller alone holds |

So in the window the claim "handed out once" holds against a caller that builds no nonce
record, imports no `ports/nonce` and passes each drawn epoch once; it is a convention
there and the guarantee line says so. The window ends when step 3 lands. No consumer
spends a token inside it: `E246` steps 4 and 5 land after `N91` in the order above, and
`E244` step 4 names this element built (`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:208`), which step 0 of that build reads as step 3.

### Step 0: re-measure (writes nothing)
- **Order:** the memopts track has finished; HEAD and `bin/chirality-bin` recorded.
- **Phase number:** grep `run-tests.sh` (HEAD and working copy), `docs/`, `records/`,
  `.planning/`, `lib/`, `prog/`, `tools/` for `phase 202`, any case; a claim moves §4.
- **Anchors:** `ports/nonce`, `RawCell`, `RawTok`, `RawCap`, `nonce-cell-new`,
  `fail-cap-`, `nb-nonce-`, `nb-fail-cap-`, `crypto/nonce-cell`, `NonceTok`, `nm-parent`
  occur nowhere under `lib/`, `prog/`, `tools/`; `git log 324a7b04..HEAD` over each §2
  target, any moved line re-read.
- **Landed since:** which of `E214`, `E216`, `E206`, `E207`, `E243`, `E262`, `E331`, `N54`,
  `N91`, `E406` is built. `E262` built: the seven crossings join its fixed-type table in
  step 1's commit (family `kf-cross`), its texts verbatim. `E406` built: its `sys-lib` and
  `crossing-wraps` rows are re-read and this element appends after them.
- **Baselines** (remote, saved): Phases 25, 46, 58, 61, 191, the whole suite's tally.
- **Size:** S, nothing written.

### Step 1: the port, the routines, the subject rows (compiler source)
- **Target:** new `lib/ports/nonce.port`; `lib/lowering/tal/sys.chiral`;
  `lib/lowering/tal/crossing-wraps.chiral`; `lib/lowering/tal/erase.chiral`; new
  `prog/e414-nonce-subject.chiral`, `prog/gate-nonce-cell.chiral`,
  `tools/test/nonce-cell.sh`; one `run_phase 202 "the nonce cell (E414)" nonce-cell.sh`
  line in `tools/test/run-tests.sh`.
- **Change:**
  - `nonce.port`, importing `prelude/prelude` alone, its header naming the cell, the
    word width, the refusing close and that no crossing sets a count:
    ```
    (porttype RawCell) (porttype RawTok) (porttype RawCap)
    (data RawNext () (raw-tok (1 c RawCell) (1 t RawTok)) (raw-end (1 c RawCell)))
    (data RawAdmit () (raw-admit (1 c RawCap)) (raw-stopped (1 c RawCap)) (raw-long (1 c RawCap)))
    (data RawFail () (raw-live (1 c RawCap)) (raw-dead (1 c RawCap)))
    (extern nonce-cell-new   (=> Unit RawCell))
    (extern nonce-cell-next  (=> (1 c RawCell) RawNext))
    (extern nonce-tok-take   (=> (1 t RawTok) I64))
    (extern nonce-cell-close (=> (1 c RawCell) Unit))
    (extern fail-cap-new     (=> I64 I64 RawCap))
    (extern fail-cap-admit   (=> (1 c RawCap) I64 RawAdmit))
    (extern fail-cap-fail    (=> (1 c RawCap) RawFail))
    (extern fail-cap-close   (=> (1 c RawCap) Unit))
    ```
  - Six `TIFn`s after `nb-env-close-t`, appended to `sys-lib` (`:3707`), each commented
    with its tags:
    - `nb-nonce-cell-new ()`: `ti-bnew 8`, `nb-cell-put-i64 cell 0 0`, `ti-ret cell`.
    - `nb-nonce-cell-next (c)`: `n = nb-cell-i64 c 0`; `n = -1` by `op-eqi`:
      `(ti-cona 1 [c])`; else `nb-cell-put-i64 c 0 (n + 1)`, then `(ti-cona 0 [c, n])`.
      The write precedes the result; the process is single-threaded
      (`lib/lowering/tal/sys.chiral:858`).
    - `nb-nonce-cell-close (c)`: `nb-cell-put-i64 c 0 -1`; `ti-ret 0`.
    - `nb-fail-cap-new (cap lm)`: `ti-bnew 24`; words 0, `cap`, `lm` at 0, 8, 16. A cap
      at or below 0 is a cell born stopped; `lm = -1` admits any length.
    - `nb-fail-cap-admit (c l)`: `f`, `cap`, `lm` read; `cap <= f`: `(ti-cona 1 [c])`;
      `0 <= lm` and (`l < 0` or `lm < l`): `(ti-cona 2 [c])`; else `(ti-cona 0 [c])`.
    - `nb-fail-cap-fail (c)`: `f + 1` written; `cap <= f + 1`: `(ti-cona 1 [c])`; else
      `(ti-cona 0 [c])`.
    - `nb-fail-cap-close (c)`: `cap` written into word 0; `ti-ret 0`.
  - `crossing-wraps`: six rows after `"env-close"` (`:76`), each to its `nb-` name, one
    `)` more on the run (`:77`). `erase.chiral`: `(pair "nonce-tok-take" "nb-id")` after
    `"adopt-fd"` (`:166`), commented as `adopt-fd`'s peel.
  - The widths, stated in the header and pinned by rows: the counter is the whole 64-bit
    word, handed out from 0 to 2^64 − 2 and ended at 2^64 − 1; the failure count and the
    cap are positive `I64`s, the cap clamped by the module at 2^63 − 1, so the count
    never wraps.
  - The subject, judge and front end on `E392`'s Phase 191 form
    (`prog/e392-host-subject.chiral`, `prog/gate-host-routines.chiral`,
    `tools/test/host-routines.sh`): the subject is hand TAL linking the edited `sys-lib`,
    so each subject mutant runs with no compiler build. Rows S1 to S7 and C1 (§4). The
    judge imports `evidence/gate-judge` and `evidence/expect` and never `ports/nonce` or
    `crypto/nonce-cell` (`records/author-calls.md:545`, `:546`).
- **Build rule:** compiler source. `build-new`, test, promote, generations from the same
  blob until two consecutive are byte-identical, a non-empty check before every `cmp`, a
  stop at `C4` (`docs/definitions/working-discipline.md:15-41`). Expected `C1 != C2`,
  `C2 == C3`: every image carries `sys-lib`. Then Phase 25's `E185_BASE_REV`, Phase 58's
  corpus and Phase 61's `@Q@` re-pinned in the promotion's commit, as `E392`'s step 6.
- **Size:** L, about 330 lines (port 35, `sys.chiral` 120, subject 90, judge 60 for
  these rows, front end 25).

### Step 2: the module, the opens, the fixture rows
- **Rests on:** step 1; `E207` built (`TagLen`, `DeriveUse`, `d-epoch`); `E214` steps 1
  and 2 (`KeyIx`, `Key`, `key-bytes`, `crypto/keyguar`, `with-root`); `E216` step 2
  (`Node`, `derive-key`, `derive-node`); `E206` step 5 (`derive`); `E243`'s gate (probe 12
  lowers `nm-chacha` at an entry today; the gate is the rung). No build of `N53`, `N54`
  or `N91`.
- **Target:** new `lib/crypto/nonce-cell.chiral`; the judge; new fixtures under
  `tools/test/samples/e414/`.
- **Change:** `(module crypto/nonce-cell (cat C) (alt upper))`, importing
  `prelude/prelude`, `ports/nonce`, `crypto/keyix`, `crypto/keyguar`, `crypto/domain`.
  - Records, every handle field at quantity 1, so each is linear by `E242`:
    `(data NonceMode () (nm-duplex) (nm-chacha) (nm-parent))`;
    `NonceCell`, `NonceTok`, `CellDead`, `FailCap`, `CapDead`, each
    `((i KeyIx) (m NonceMode))` over one raw field (`ncl`, `ntk`, `cdead`, `fcap`,
    `capdead`); `(NextR i m)` with `next-tok (1 c (NonceCell i m)) (1 t (NonceTok i m))`
    and `next-end (1 d (CellDead i m))`; `(AdmitR i m)` with `adm-ok`, `adm-long`
    (each a `FailCap`) and `adm-stopped` (a `CapDead`); `(FailR i m)` with `fail-live` and
    `fail-stopped`; `(data Epoch () (epoch (eb Bytes)))` and `EpochR` (`ep-ok`,
    `ep-len (n I64)`); `PVal` and `PValR` the same at 8 B.
  - Exported defs, the names the consumers import:

    | name | type |
    |---|---|
    | `nonce-next` | `(-> (0 i KeyIx) (0 m NonceMode) (=> (1 c (NonceCell i m)) (NextR i m)))` |
    | `nonce-take-chacha` | `(-> (0 i KeyIx) (=> (1 t (NonceTok i nm-chacha)) Bytes))`, 8 B |
    | `nonce-take-duplex` | `(-> (0 i KeyIx) (=> (1 t (NonceTok i nm-duplex)) Bytes))`, 8 B |
    | `nonce-close`, `nonce-dead-close` | the cell, the dead cell, to `Unit` |
    | `nonce-le64` | `(-> I64 Bytes)`, the word's eight bytes low first |
    | `epoch-of`, `pval-of` | `(-> Bytes EpochR)`, `(-> Bytes PValR)` |
    | `open-epoch` | `(-> (0 i KeyIx) (0 R (type 0)) (w m NonceMode) (=> (Node i) Epoch (-> (0 j KeyIx) (=> (Key j) (1 c (NonceCell j m)) R)) R))` |
    | `open-epoch-parent` | `(-> (0 i KeyIx) (0 R (type 0)) (=> (Node i) Epoch (-> (0 j KeyIx) (=> (Node j) (1 c (NonceCell j nm-parent)) R)) R))` |
    | `open-child` | `(-> (0 p KeyIx) (0 R (type 0)) (w d DeriveUse) (w m NonceMode) (=> (Node p) (1 t (NonceTok p nm-parent)) (-> (0 j KeyIx) (=> (Key j) (1 c (NonceCell j m)) R)) R))` |
    | `recv-epoch-duplex`, `recv-child-duplex` | the received `Epoch`, or `(w d DeriveUse)` and a received `PVal`, to a callback `(=> (Key j) (1 f (FailCap j nm-duplex)) R)` |
    | `recv-epoch-chacha`, `recv-child-chacha` | the same with `ℓ_m` as `(refine I64 (>= 1))`, to `(=> (Key j) (1 f (FailCap j nm-chacha)) R)` |
    | `recv-epoch-parent` | the received `Epoch` to `(=> (Node j) R)`, no cell and no cap |
    | `nonce-admit-duplex` | `(-> (0 i KeyIx) (=> (1 f (FailCap i nm-duplex)) (AdmitR i nm-duplex)))` |
    | `nonce-admit-chacha` | `(-> (0 i KeyIx) (=> (1 f (FailCap i nm-chacha)) I64 I64 (AdmitR i nm-chacha)))`, the associated data's and the ciphertext's byte lengths |
    | `nonce-fail` | `(-> (0 i KeyIx) (0 m NonceMode) (=> (1 f (FailCap i m)) (FailR i m)))` |
    | `cap-close`, `cap-dead-close` | the cap, the dead cap, to `Unit` |
    | `cap-duplex`, `cap-chacha` | `I64` 16384; `(-> (refine I64 (>= 1)) I64)` |
    | `nonce-cell-guar` | `(List KeyGuar)`, `g-brand` |

  - Bodies. Every open derives through `crypto/keyix` and calls its callback at the
    derived index, whose binder is rigid inside the callback whatever term is passed
    (`docs/elements/specs/E216-derivation-hierarchy-key-held-by-SPEC.md:84`): `open-epoch`
    calls `derive-key i d-epoch node (eb ‖ mode-byte m)` and passes the callback that key
    and `(ncl (nonce-cell-new unit))` at `kd i d-epoch`; `open-epoch-parent` the same
    through `derive-node` at mode byte 2; `open-child` takes the parent token's 8 B by
    `nonce-tok-take` and `nonce-le64`, derives under `d` with context `value ‖ mode-byte
    m`, and draws nothing; each receiving open derives the same key from the received
    bytes and passes `(fcap (fail-cap-new cap lm))`, `lm` −1 for the duplex. Mode bytes:
    `nm-duplex` 0, `nm-chacha` 1, `nm-parent` 2. Contexts are 17 B and 9 B, inside the
    98 B `derive` admits (`docs/elements/specs/E206-keccak-sponge-SPEC.md:360`).
  - `cap-chacha lm` is `⌊9007199254740992 / (lm + 1)⌋`, 2^(103−50) over the blocks plus
    the length block (FD-102 §3); `cap-duplex` is 2^(64−50). Both name the profile's 50
    once, `forge-exp`, `records/author-calls.md:683`. `nonce-admit-chacha` computes
    `⌈aad/16⌉ + ⌈ct/16⌉` and passes it to `fail-cap-admit`.
  - The head comment states the guarantee and the window of §3 in one paragraph: the
    claim holds by type from step 2 against a caller that uses only the exports, and
    against every caller from step 3.
  - Fixtures and rows U1 to U5, E1, K1 to K3, L1 to L8, C2 (§4).
- **Size:** L, about 520 lines (module 200, fixtures 220, judge rows 100).

### Step 3: the keep and the reach. Waits on `N53`, `N54`, `N91`
- **Waits on:** `enforcement/N53` (`E331`, audited, unbuilt), `enforcement/N54` and
  `enforcement/N91` (both `open`, no design; `docs/arcs/enforcement-arc.md:608`,
  `:1698`, each already naming `E414` among its consumers). Written to the property, as
  `E253` step 4 is (`docs/elements/specs/E253-chacha20-held-requirements-2-3-SPEC.md:629-660`);
  each spelling that names an `N54` or `N91` form is fixed when that design lands, and
  this step is re-audited then.
- **Target:** `lib/crypto/nonce-cell.chiral`, `lib/ports/nonce.port`, at the forms those
  designs give; the judge.
- **Change:** `ncl`, `ntk`, `cdead`, `fcap`, `capdead`, `epoch` and `pval` kept in
  `crypto/nonce-cell`; `ports/nonce` names its importers, `crypto/nonce-cell` and the
  gate's identities; `open-epoch` and `open-epoch-parent` reached by the one drawing
  caller and the gate's identities, by `N91`'s list on a module that holds them or by
  `N54`'s kept def with that reach. The drawing caller is `K47`'s link open, unbuilt; it
  joins the list in its own commit. The rows W1 to W4 go live and the guarantee line
  drops the window.
- **Conditions on the enforcement designs:** `N53`'s question (1) answered so an import
  does not carry `ports/nonce`'s names onward, or `N91` refusing a carried name of a
  listed module; `N91`'s gate identity for this element's fixtures; under `N91`, a module
  for the two epoch opens that may mint a cell, which needs `N54`'s kept constructor to
  admit that module or the opens to stay beside the records under `N54`'s kept def.
- **Size:** S, by those forms.

## 4. Conformance gate

**Named phase:** Phase 202, *"the nonce cell (E414)"*, `tools/test/nonce-cell.sh`,
judge `prog/gate-nonce-cell.chiral`, built by the promoted binary.

**The subject** prints one line per call, each result's tag read by a boxed `ti-tcase`,
each returned handle compared with the one passed (`same`), and the cell's words read
through `nb-cell-i64`:

| row | call | expected |
|---|---|---|
| S1 | `new`; `next` three times | tags 0 0 0, values 0 1 2, `same` 1, word 3 |
| S2 | `new`; word written −2; `next`; `next`; `next` | tag 0 value −2 word −1; tag 1 `same` 1 word −1; tag 1 |
| S3 | `new`; `next`; `close`; word | −1 |
| S4 | `fail-cap-new 3 -1`; `admit 0`; `fail` three times; `admit 0` | 0; 0 0 1; 1; word 0 is 3 |
| S5 | `fail-cap-new 5 10`; `admit 10`; `admit 11`; `admit -1` | 0; 2; 2 |
| S6 | `fail-cap-new 0 -1`; `admit 0` | 1 |
| S7 | `fail-cap-new 5 -1`; `close`; word 0 | 5 |

**The fixtures,** built through `bin/chirality` at a fixed root by `with-root`, a fixed
epoch and a fixed parent value, each printing hex and exiting 42:

| row | reads | expected |
|---|---|---|
| U1 | one ChaCha open, three `next`, each taken | `0000000000000000`, `0100000000000000`, `0200000000000000`, in that order |
| U2 | one duplex open, the same | the same three |
| U3 | `open-epoch` twice on one root with epochs A and B; and twice with A | `key-bytes` differ; equal |
| U4 | `open-epoch` with A at `nm-duplex` and at `nm-chacha` | `key-bytes` differ |
| U5 | `open-epoch-parent`, two tokens, two `open-child` under one `d` | the child keys differ |
| E1 | `nonce-le64` at 0, −2^63, −2 | `0000000000000000`, `0000000000000080`, `feffffffffffffff` |
| K1 | `cap-duplex`; `cap-chacha` at 1024 and at 2^53 | 16384; 8787511468039; 0 |
| K2 | `recv-epoch-duplex`, then `nonce-fail` until stopped | live 16383 times, stopped at the 16384th, the count printed |
| K3 | `recv-epoch-chacha` at `ℓ_m` 4; admit at ciphertext 64 B and 65 B | `adm-ok`; `adm-long` |

**Load refusals,** each with a twin that loads and exits 42, so a refusal on an unrelated
cause reads red on its twin:

| row | program | expected | twin |
|---|---|---|---|
| L1 | a token returned out of one `open-epoch` as `R` and spent under a second open's key | refused | none: `R` cannot name `j`, so the twin is U1 |
| L2 | a seal stub spelled as `E246` step 4 spells `otk-chacha0`, given a key at `a` and a token at `b` (probe 7) | `type mismatch` | probe 8's form |
| L3 | a duplex token at `nonce-take-chacha` (probe 11) | `type mismatch` | probe 12's form |
| L4 | one token spent twice (probe 13) | `field binder usage mismatch` | probe 13b's form |
| L5 | a token and a cell each at ω (probes 14, 10) | `quantity omega` | U1 |
| L6 | a `CellDead` at `nonce-next`; a `CapDead` at `nonce-admit-duplex` (probe 16) | `type mismatch` | S2 and K2 |
| L7 | a `FailCap` at `nonce-take-chacha` (probe 20) | `type mismatch` | K3 |
| L8 | `open-child` with the parent token at another index (probe 19); and a token at `nm-chacha` in place of `nm-parent` | `type mismatch` | probe 18's form |

**Censuses.** C1, in the judge over `surface/parse` of `lib/ports/nonce.port`: exactly the
seven crossings at the types step 1 writes, each `=>`; `RawTok` in no result but
`RawNext`'s; no crossing takes an `I64` beside a `RawCell` and `nonce-cell-new` takes
`Unit`, so no crossing sets a count or takes a stored mark (`records/author-calls.md:682`;
`docs/arcs/parts/crypto-primitives-K30.md:697-705`). C2, over `crypto/nonce-cell`'s
signatures: no receiving open's callback domain holds `NonceCell`, and no export returns
`NonceTok` but `NextR`'s arm.

**Waiting rows,** declared from step 2 and run from step 3: W1 a token rebuilt at another
index (probe 9's form) refused; W2 a `CellDead` rebuilt as live (probe 17) refused; W3 a
fixture importing `ports/nonce` refused; W4 a fixture outside the drawing caller's reach
calling `open-epoch` refused, and its mutant the reach widened.

**No row passes on zero cases.** Each row names the lines it reads and reads red when any
is absent; K2 prints its count and reads red below 16384 crossings; a refused mutant edit
empties that mutant's source and reads red on every row, as `E392`'s front end does
(`docs/elements/specs/E392-every-extern-tree-calls-on-SPEC.md:376-377`). A waiting row
prints `waits` and is counted neither passed nor failed; the done-line names the waiting
set, pinned to W1 to W4 until step 3.

**Mutants, each run.** Subject mutants are a scratch `lib/` with one edit and the subject
rebuilt over it by the shipped binary; module mutants edit `crypto/nonce-cell` alone.

| mutant | edit | red |
|---|---|---|
| MN1 | `next` writes `n` back (no advance) | S1, U1, U2 |
| MN2 | `next`'s end test removed (the word wraps) | S2 |
| MN3 | `next`'s end test at −2 | S2 |
| MN4 | `next`'s end arm built at tag 0 | S2 |
| MN5 | `close` writes 0 | S3 |
| MN6 | `RawNext`'s two arms reordered in the port | S1, S2, U1 |
| MC1 | `fail` compares `cap < f + 1` | S4, K2 |
| MC2 | `admit` skips the length test | S5, K3 |
| MC3 | `admit` skips the stopped test | S4, S6 |
| MC4 | `fail-cap-close` writes 0 | S7 |
| MC5 | `erase` routes `nonce-tok-take` to a routine answering 0 | U1, U2 |
| MK1 | `cap-chacha` divides by `lm` | K1 |
| MK2 | `cap-duplex` at 2^63 − 1 | K1, K2 |
| ME1 | `nonce-le64` writes the high word first | E1, U1, U2 |
| ME2 | `open-epoch` leaves the epoch out of the context | U3 |
| ME3 | `open-epoch` leaves the mode byte out | U4 |
| ME4 | `open-child` leaves the parent value out | U5 |
| ML1 | `nonce-take-chacha` generic in `(0 m NonceMode)` | L3 |
| ML2 | `NonceTok`'s field at ω | L4, L5 |
| ML3 | `open-epoch`'s callback at the fixed index `(kd i d-epoch)` in place of a binder | L1 |
| ML4 | `open-child` takes the parent token at a second index | L8 |
| ML5 | `CellDead` and `CapDead` replaced by the live types in the stopped arms | L6 |
| ML6 | `recv-epoch-chacha`'s callback given a `NonceCell` | C2 |
| MP1 | the port gains `(extern nonce-cell-at (=> I64 RawCell))` | C1 |
| MP2 | one crossing declared `->` | C1 |

L2's refusal is the index's and holds at any consumer naming one `j` for both; its own
convicting mutant lands with each consumer (`E246` step 4, `E244` step 4). L7 is the
type head's and has no mutant here; C2 convicts a receiving cell. W1 to W4 carry their
mutants from step 3.

- **Baseline:** Phase 202 does not exist; no anchor of step 0 occurs.
- **Expected:** after step 1, S1 to S7 and C1 green and MN1 to MN6, MC1 to MC4, MP1, MP2
  red on the rows of their sets that step 1 runs; after step 2, every row but W1 to W4 green and every mutant on its
  set; after step 3, W1 to W4 green.
- **Done when:** Phase 202 reads 30 passed, 0 failed, with every mutant red on exactly its
  pinned set and no row waiting; Phases 25, 58 and 61 green at their new pins and every
  other phase at step 0's reading.

### The attack classes of Shard 7

`docs/banks/attack-position.md:224-263`, as the design swept it
(`docs/arcs/parts/crypto-primitives-K30.md:715-731`), carried into rows:

| class | CWE | row |
|---|---|---|
| a nonce reused under one key | 323 | U1, U2, S1, S2, L1 to L5, L8; W1 to W3 |
| an extern at a type other than its routine's | 686, 843 | C1 pins the seven types; `E262`'s table when built (step 0); `enforcement/N70` |
| a handle forged from an integer | 822, 843 | C1: no crossing yields a handle from an integer but `fail-cap-new`, which mints a fresh cell; W1 to W3 |
| an argument truncated at the crossing | 197, 681 | S2 at 2^64 − 2 and 2^64 − 1, E1 at 2^63 and 2^64 − 2 |
| an error read as a value | 393, 252 | the end, the stop and the length are arms (S2, S4, S5); no exit code carries them |
| a result at the wrong tag | 843 | MN4, MN6; `lowering-and-emit/LE41` |
| a call the effect row did not grant | 862 | C1: every crossing `=>` |
| an error arm consuming a handle | 772, 775 | `same` in S2 and S4; the dead types closed (L6) |
| a double fetch | 367 | one read per word per crossing in a private arena cell (§2) |
| the kernel writing a cell, a terminator, a descriptor | 787, 471, 170, 772 | not reached: no `ti-sys` in the six routines |

## 5. Residue and links

- **Deliberately unbuilt:**
  - A child open in parent form, and its receiving twin, for a chain deeper than one
    level: `K35` and requirement 7, which decide the tree; each is one more def on
    `open-epoch-parent`'s form.
  - The fork: an arena cell is copied by `fork`, and no port names a fork today
    (`lib/ports/process.port`). The limit lasts until a row adds a port that forks with
    surface code in the child; that row owes a child holding no parent cell, by a cell
    the child reads as ended. Owed research beside it (§2 prior art).
  - A memory image restored with its cell, and a VM image restored before the open:
    Q6's limits (`docs/arcs/parts/crypto-primitives-K30.md:291`), `key-custody/KC68`,
    `KC70`, and `K13`'s target declaration.
  - The duplex cap above 2^14 under a 16 B tag: available once a type ties the cap's τ
    to the verifier's `x-seal t`; `E244`'s receiving entries would carry it.
  - `chacha-xor`'s caller-named nonce: `E253` step 4 and `N91`.
  - The replay window and the epoch's frame: `K47`.
- **Owed in other files** (none written here):
  - `docs/elements/specs/E246-one-time-key-key-material-SPEC.md:89`: the token is
    `(NonceTok j nm-chacha)`, a linear record over the bare `RawTok`, its constructor kept
    by `N54`, read by `nonce-take-chacha`; `crypto/otk` keeps `(cat A)`, since the
    externs bind in `ports/nonce` (§2).
  - `:215-216`: `K30`'s token "`designed`, `unminted`, blocked on its Q2 and Q3" is
    `E414` step 2, the claim from step 3.
  - `:229-232`: `otk-chacha0` takes `(0 j KeyIx)`, `(Key j)` and
    `(1 t (NonceTok j nm-chacha))`, builds `ChaKey` from `key-bytes` and the 12 B nonce
    as four zero bytes and `nonce-take-chacha`'s 8 B; its record is
    `(Otk s-chacha0 32 j)`. A row owed with it: that 12 B form at three values, the
    design's encoding row (`docs/arcs/parts/crypto-primitives-K30.md:537-542`), since
    the 12 B form is built in `crypto/otk`.
  - `:247-248`: `K30` Q3 is ruled (`records/author-calls.md:683`); the handle is
    `(FailCap j nm-chacha)`.
  - `:250-253`: `otk-chacha0-open` takes its key from `recv-epoch-chacha` or
    `recv-child-chacha`, calls `nonce-admit-chacha` before the MAC and `nonce-fail` on a
    mismatch, and `OtkV`'s arms carry the `FailCap` or `CapDead` back.
  - `:363`, `:373`: the cap's value is `cap-chacha`; the design's site table holds the
    parcel's row (`docs/arcs/parts/crypto-primitives-K30.md:462-467`).
  - `docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:67`, `:208`,
    `:381`: `K30` is `E414`; step 4 waits on its step 3.
  - `:197`: `start` takes `(0 i KeyIx)`, `(Key i)` and `(1 t (NonceTok i nm-duplex))`,
    and `v` in `N = enc(u) ‖ v` is `nonce-take-duplex`'s 8 B; the receiving entries,
    `unwrap` and `open`, take `(FailCap i nm-duplex)` with `nonce-admit-duplex` before the
    tag check and `nonce-fail` after a failed one, a line the SPEC does not yet hold.
  - `docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:263-275`: the census
    class for indexed handles (§2), in whichever commit lands second.
  - `docs/elements/specs/E253-chacha20-held-requirements-2-3-SPEC.md:631`: `K30` is
    `E414`, specced.
  - `docs/arcs/enforcement-arc.md:1698`: `N91`'s consumer line for `E414` gains
    `ports/nonce`'s importer list beside the epoch open's reach.
  - `docs/elements/ledger.md:667`: the dependency cell gains `E207`, `E216` and `N53`;
    `K47` and `N2` are the drawing caller's, outside this element's build.
  - `docs/arcs/parts/crypto-primitives-K30.md`, to its next revisit: `nm-parent` and the
    parent form (`:477-484`, `:624`); the refusing close (`:729`); the duplex cap at 2^14
    for both tags (`:443`); the runtime as `TIFn`s (`:326-330`); the size, now about 850
    lines over three steps.
  - `docs/arcs/parts/crypto-primitives-K19.md:191`, owed by the design already.
- **Follow-on:** `E244` step 4, `E246` steps 4 and 5, `K58`'s part 5, `E253` step 4;
  `K47`'s link open, the drawing caller; `enforcement/N53`, `N54`, `N91`.
- **Related:** [[arcs/parts/crypto-primitives-K30]], [[arcs/crypto-primitives-arc]],
  [[working-discipline]], [[banks/attack-position]], [[banks/port]].
