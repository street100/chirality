---
element: E414
slug: nonce-cell-under-each-key
title: "**The nonce cell: under each key either keyed mode seals with, the session value is handed out once and no seal names it**"
design: arcs/parts/crypto-primitives-K30.md
status: audited
updated: 2026-11-23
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
| the mode at the open | each open names its mode and puts its byte in `derive`'s context (`:621-630`) | `(w m NonceMode)` carries the mode both at run time and in the cell's type, and a callback at the other arm is refused (probes 21, 22) | agrees: one generic def per sending kind. Where the mode rides in the derivation is the next row's |
| where the mode rides | in `derive`'s context, after the epoch (`docs/arcs/parts/crypto-primitives-K30.md:627-628`) | `E207`'s SPEC re-audit decided it by the configuration rule (`docs/arcs/parts/crypto-primitives-K23.md:196`): the mode rides in the label, as an arm of its own at the next free `DeriveUse` tag, 72 today, over a mode sum declared in `crypto/domain`, owed by `K30` at `docs/arcs/parts/crypto-primitives-K30.md:627-628`, the arm landing in `E207` by revisit once `K30`'s design writes it (`docs/elements/specs/E207-domain-separator-SPEC.md:923-940`; ⚑ *2026-11-23: now `docs/elements/specs/E207-domain-separator-SPEC.md:961-978`*). `derive-node` and `derive-key` each make one call of `derive` on the label, the parent's bytes and the context (`docs/elements/specs/E216-derivation-hierarchy-key-held-by-SPEC.md:176-181`), so a parent node and a sealing key opened over one link node and one epoch differ only by the mode's value. The child derivation's label is `K35`'s and requirement 7's, and no row names an arm for it (`docs/elements/specs/E207-domain-separator-SPEC.md:805-808`; ⚑ *2026-11-23: named since as `d-child m`, tag 73, `docs/elements/specs/E207-domain-separator-SPEC.md:1007`, §10*); both receiving child opens can run over one received parent value, which puts its mode in the label by the same rule | refuses the design's line, reported to `K30`'s revisit. `NonceMode` is declared in `crypto/domain` with three arms; the epoch opens derive under the epoch-mode arm at `m` with the 16 B epoch as the whole context, the child opens under the child arm carrying `m` with the 8 B parent value as the whole context. Both arms are spelled by `K30`'s revisit (the child's with `K35` and requirement 7) and landed in `E207`; step 2 waits on both and is re-audited for their spelling. `nm-parent` is the mode sum's third value, which separates a parent node's bytes from either sealing key's. ⚑ *2026-11-23: the epoch opens derive under `d-epoch-mode m`, tag 72, the child opens under `d-child m`, tag 73, both landed in `docs/elements/specs/E207-domain-separator-SPEC.md` §10 (`:1004-1007`)* |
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
| the gate's phase | a phase of its own | `run_phase` lines reach 201 (`tools/test/run-tests.sh:448`); phases 190 to 199 are claimed in tracked text; `phase 202` occurs nowhere under `docs/`, `records/`, `tools/`, `lib/` or `prog/` | constrains: Phase 202, re-grepped at step 0 |
| a waiting row | rows run once `N54` and `N91` land (`docs/arcs/parts/crypto-primitives-K30.md:658-659`) | the suite adds the last `N passed, M failed` line of each phase's log and nothing else (`tools/test/run-tests.sh:142-146`), and no gate in the tree prints a waiting row; a row that needs a later step lands in that step's commit (`docs/elements/specs/E212-output-length-security-parameter-every-SPEC.md:68`) | constrains: W1 to W4 and their mutants land in step 3's commit; Phase 202 reads 26 rows until then |
| the routines' check | below the checker, by `records/author-calls.md:812`'s direction (`docs/arcs/lowering-and-emit-arc.md:754-756`) | a hand `TIFn` is the erased form; `ck-fn` checks the typed SSA (`lib/lowering/tal/check.chiral:1-17`) and `sys-check` reads only a `ti-sys` (`lib/lowering/tal/sys-check.chiral:1-9`), so no checker reads the six today. `E410` (SPEC `audited`, unbuilt) types every hand function in `sys.chiral` and `bytes.chiral` as a checked block (`docs/elements/specs/E410-checked-lower-level-blocks-hand-SPEC.md:45-50`), and its either-order list names each element that adds hand functions, `E393`'s four among them (`docs/elements/specs/E410-checked-lower-level-blocks-hand-SPEC.md:159-164`). `E392`, `E393` and `E406` carried their crossings' rows in `E359`, `E360`, `E262`, `E366`, `E300` by whichever lands second (`docs/elements/specs/E406-socket-write-that-neither-blocks-SPEC.md:73`, `docs/elements/specs/E406-socket-write-that-neither-blocks-SPEC.md:128-131`) | constrains: the six routines and the `nb-id` row join `E410`'s set, typed by whichever of step 1 and `E410` lands second; under `E300` each names its constructor in place of a literal tag; the seven names enter `E359`'s nameable set with no syscall, `E360`'s seal-safe set, `E262`'s table, `E366`'s route and `E388`'s ledger by the same rule (step 0) |
| two calls on one cell at once | not stated | the native process is single-threaded (`lib/lowering/tal/sys.chiral:858`); `nb-signal` sets only `SIG_DFL` or `SIG_IGN` (`lib/lowering/tal/sys.chiral:739-743`), so no handler runs program code; no routine of the six calls program code | agrees: a `next` cannot run between another `next`'s read and its write. A port that adds a thread or a handler running program code owes the serialisation (§5) |
| a closed cell's word reused | not stated | the arena is a bump allocator that frees nothing (`lib/lowering/tal/sys.chiral:858-859`); a close consumes the cell's one handle, and a cell closed then passed to `next` fails `load: linear binder usage mismatch` (`e414-audit` probe 3; its twin, the close alone, exits 2) | agrees: no word is handed to a second cell, and no handle survives its close |
| a handle from an integer | no crossing yields a raw handle from an integer (`docs/arcs/parts/crypto-primitives-K30.md:724`) | a program declaring its own `(porttype RawTok)` and `(extern adopt-fd (=> I64 RawTok))` loads and runs, exit 3 (`e414-audit` probe 1): a compiler-known name declared at a false type mints a porttype value from any word, PRB-123's class (`records/lenses/problems.md:1730`). A data result is refused, `extern adopt-fd meets a transparent type at a hand routine` (`e414-audit` probe 2; `lib/lowering/tal/erase.chiral:251-253`), so a nonce record cannot be minted that way | constrains: a fourth door of the window, tree-wide and shared by `E214`'s `key`, ended by `E262` (`enforcement/N70`, SPEC `audited`, unbuilt), which admits each compiler-known name at its fixed type alone |
| the fork | no cell crosses a fork (`docs/arcs/parts/crypto-primitives-K30.md:290`, Q5) | the one forking crossing runs no surface code in the child (`lib/lowering/tal/sys.chiral:854-866`, as the audit read it); an arena cell is copied by any fork | agrees for today; a limit with its end (§5) |

- **Constraints carried into §3:** six `TIFn`s and one peel; `C2 == C3`; Phases 25, 58,
  61 re-pinned; the refusing close; `CellDead` and `CapDead`; the parent form and
  `nm-parent`; `Epoch` and `PVal`; the duplex cap at 2^14; `ℓ_m` stored and admitted;
  `(cat C)`; off the façade; `E214`'s census class; Phase 202; the mode in the label, its
  two arms waited on; the six routines in `E410`'s set and the five registries; W1 to W4
  in step 3's commit; the fourth door and `E262`.
- **Refusals:** one. The mode rides in the label by `E207`'s decision
  (`docs/elements/specs/E207-domain-separator-SPEC.md:923-940`; ⚑ *2026-11-23: now `docs/elements/specs/E207-domain-separator-SPEC.md:961-978`*), where the design puts it in
  the context; reported to `K30`'s revisit, and step 2 waits on it. The parent form and the
  third arm are what `E216`'s rule that only a `Node` derives makes of the design's "parent
  key"; that shape stands, owed to the same revisit.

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
| 2, the module, the opens, the fixtures | none | after step 1 and after `E207` with the two mode arms, `E214` steps 1 and 2, `E216` step 2 and `E206` step 5; may land before `N53` |
| 3, the keep and the reach | all three | after `N91`, beside or before `E246` step 3; before `E246` steps 4 and 5, which spend the token and the cap |

**The window.** From step 2 until step 3 lands, typed code that keeps to the exported
opens, `nonce-next` and the takes cannot spend a token twice (probe 13), under another
open's key (probe 7), under the other mode (probe 11), across opens (`k30-audit` probe 6),
or copy a cell (probe 10). Four doors stay open, each named with what closes it:

| door | measured | closed by |
|---|---|---|
| a token, cell, dead cell or cap built or cased by an importer at any index (`ntk`, `ncl`, `cdead`, `fcap`, `capdead`) | probes 9, 17 | `N54` keeping them, with `N53` so the keep reaches later extents |
| the raw crossings named by any module that imports `ports/nonce`, so a second cell sits under one key | by construction: any import reaches an export (`lib/module/loader.chiral:211`) | `N91`: `ports/nonce` names `crypto/nonce-cell` and the gate's identities |
| `open-epoch` or `open-epoch-parent` called with an `Epoch` no draw produced, or twice with one `Epoch` | by construction: `epoch-of` builds an `Epoch` from any 16 B, and an `Epoch` is ω | `N91`'s importer list or `N54`'s kept def, the reach the drawing caller alone holds |
| a compiler-known name declared at a false type, minting a raw handle or token from a word (PRB-123) | `e414-audit` probe 1 | `E262`. Tree-wide, and `E214`'s `key` shares it, so it outlasts step 3 until `E262` builds |

So in the window the claim "handed out once" holds against a caller that builds no nonce
record, imports no `ports/nonce`, passes each drawn epoch once and declares no
compiler-known name at a false type; it is a convention there and the guarantee line says
so. The first three doors end when step 3 lands, the fourth when `E262` builds; the
guarantee line names whichever is still open. No consumer spends a token inside the first
three: `E246` steps 4 and 5 land after `N91` in the order above, and `E244` step 4 names
this element built (`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:208`),
which step 0 of that build reads as step 3. A consumer's own claim names the fourth door
until `E262` builds, as this element's does.

### Step 0: re-measure (writes nothing)
- **Order:** the memopts track has finished; HEAD and `bin/chirality-bin` recorded.
- **Phase number:** grep `run-tests.sh` (HEAD and working copy), `docs/`, `records/`,
  `.planning/`, `lib/`, `prog/`, `tools/` for `phase 202`, any case; a claim moves §4.
- **Anchors:** `ports/nonce`, `RawCell`, `RawTok`, `RawCap`, `nonce-cell-new`,
  `fail-cap-`, `nb-nonce-`, `nb-fail-cap-`, `crypto/nonce-cell`, `NonceTok`, `nm-parent`
  occur nowhere under `lib/`, `prog/`, `tools/`; `git log 324a7b04..HEAD` over each §2
  target, any moved line re-read.
- **Landed since:** which of `E214`, `E216`, `E206`, `E207` (and its two mode arms), `E243`,
  `E262`, `E274`, `E300`, `E331`, `E359`, `E360`, `E366`, `E388`, `E393`, `E406`, `E410`,
  `N54`, `N91` is built. Each of `E262`, `E274`, `E300`, `E359`, `E360`, `E366`, `E388` and
  `E410` that has landed gets this element's rows in step 1's commit, as `E392`, `E393` and
  `E406` carry theirs; any that lands later carries them itself. `E262`: the seven names in
  its table, the six routed crossings in family `kf-cross` and `nonce-tok-take` beside
  `adopt-fd`'s row, texts verbatim. `E300`: each routine names its constructor in place of
  a literal tag. `E359`, `E360`: the seven nameable with no syscall, and seal-safe.
  `E410`: the six written as checked blocks under its rules, and the `nb-id` row on
  `nb-id`'s block. `E393`, `E406`: their `sys-lib`, `native-lib` and `crossing-wraps` rows
  are re-read and this element appends after them. `E274`: MP2 is re-aimed (§4).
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
      the stop is tested before the length, so a stopped cap answers stopped at any `l`;
      `0 <= lm` and (`l < 0` or `lm < l`): `(ti-cona 2 [c])`; else `(ti-cona 0 [c])`.
    - `nb-fail-cap-fail (c)`: `f + 1` written; `cap <= f + 1`: `(ti-cona 1 [c])`; else
      `(ti-cona 0 [c])`.
    - `nb-fail-cap-close (c)`: `cap` written into word 0; `ti-ret 0`.
  - `crossing-wraps`: six rows after `"env-close"` (`:76`), each to its `nb-` name, one
    `)` more on the run (`:77`). `erase.chiral`: `(pair "nonce-tok-take" "nb-id")` after
    `"adopt-fd"` (`:166`), commented as `adopt-fd`'s peel.
  - Below the checker until `E410`: the six are hand `TIFn`s that no checker reads
    (§2). The header and each routine's comment say so and name `E410` as the element
    that types them; if `E410` has landed at step 0, they are written as its checked
    blocks instead, and this step is re-audited for that form.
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
- **Build rule:** compiler source, built on shredtower through `tools/contain/remote.sh`
  from a worktree of HEAD and never on this VM. `build-new`, test, promote, generations from the same
  blob until two consecutive are byte-identical, a non-empty check before every `cmp`, a
  stop at `C4` (`docs/definitions/working-discipline.md:15-41`). Expected `C1 != C2`,
  `C2 == C3`: every image carries `sys-lib`. Then Phase 25's `E185_BASE_REV`, Phase 58's
  corpus and Phase 61's `@Q@` re-pinned in the promotion's commit, as `E392`'s step 6.
- **Size:** L, about 330 lines (port 35, `sys.chiral` 120, subject 90, judge 60 for
  these rows, front end 25).

### Step 2: the module, the opens, the fixture rows
- **Rests on:** step 1; `E207` built (`TagLen`, `DeriveUse`, `d-epoch`) with the
  epoch-mode arm and the child arm and `NonceMode` in `crypto/domain` (⚑ *2026-11-23: `E207` built with `TagLen`, `DeriveUse`, `NonceMode`, `nm-ix`, `d-epoch-mode m` at tag 72 and `d-child m` at tag 73 in `crypto/domain`, spelled by `K30`'s revisit, `docs/arcs/parts/crypto-primitives-K30.md:785-796`, and landed in `docs/elements/specs/E207-domain-separator-SPEC.md` §10*), after `K30`'s
  revisit writes them (§2); `E214` steps 1
  and 2 (`KeyIx`, `Key`, `key-bytes`, `crypto/keyguar`, `with-root`); `E216` step 2
  (`Node`, `derive-key`, `derive-node`); `E206` step 5 (`derive`); `E243`'s gate (probe 12
  lowers `nm-chacha` at an entry today; the gate is the rung). No build of `N53`, `N54`
  or `N91`.
- **Target:** new `lib/crypto/nonce-cell.chiral`; the judge; new fixtures under
  `tools/test/samples/e414/`.
- **Change:** `(module crypto/nonce-cell (cat C) (alt upper))`, importing
  `prelude/prelude`, `ports/nonce`, `crypto/keyix`, `crypto/keyguar`, `crypto/domain`.
  - Records, every handle field at quantity 1, so each is linear by `E242`. `NonceMode`
    is `(data NonceMode () (nm-duplex) (nm-chacha) (nm-parent))` in `crypto/domain`
    (§2), imported here and by each consumer that names an arm;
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
    | `open-child` | `(-> (0 p KeyIx) (0 R (type 0)) (w m NonceMode) (=> (Node p) (1 t (NonceTok p nm-parent)) (-> (0 j KeyIx) (=> (Key j) (1 c (NonceCell j m)) R)) R))` |
    | `recv-epoch-duplex`, `recv-child-duplex` | the received `Epoch`, or a received `PVal`, to a callback `(=> (Key j) (1 f (FailCap j nm-duplex)) R)` |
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
    calls `derive-key` on the link node under the epoch-mode arm at `m` (⚑ *2026-11-23: `d-epoch-mode m`*) with the epoch's
    16 B as the context, and passes the callback that key and
    `(ncl (nonce-cell-new unit))`; `open-epoch-parent` the same through `derive-node` at
    `nm-parent` (⚑ *2026-11-23: under `d-epoch-mode nm-parent`*); `open-child` takes the parent token's 8 B by `nonce-tok-take` and
    `nonce-le64`, derives under the child arm at `m` (⚑ *2026-11-23: `d-child m`*) with those 8 B as the context, and
    draws nothing; each receiving open derives the same key from the received bytes (⚑ *2026-11-23: under its sending twin's arm and mode, `recv-epoch-parent` under `d-epoch-mode nm-parent`; both arms are `docs/elements/specs/E207-domain-separator-SPEC.md` §10, `:1004-1007`*) and
    passes `(fcap (fail-cap-new cap lm))`, `lm` −1 for the duplex. Both arms and their
    spelling are `K30`'s revisit's (§2); the mode's value rides in each, so no context
    carries a mode byte. Contexts are 16 B and 8 B, inside the 98 B `derive` admits
    (`docs/elements/specs/E206-keccak-sponge-SPEC.md:360`).
  - `cap-chacha lm` is `⌊9007199254740992 / (lm + 1)⌋`, 2^(103−50) over the blocks plus
    the length block (FD-102 §3); `cap-duplex` is 2^(64−50). Both name the profile's 50
    once, `forge-exp`, `records/author-calls.md:683`. `nonce-admit-chacha` computes
    `⌈aad/16⌉ + ⌈ct/16⌉`, `ct` the ciphertext's length without its 16 B tag, and passes it
    to `fail-cap-admit`. A cap counts the failures of one receiving open; two receiving
    opens over one received epoch or parent value count apart under one key (§5).
  - The head comment states the guarantee and the window of §3 in one paragraph: the
    claim holds by type from step 2 against a caller that uses only the exports, against
    every caller that declares no compiler-known name at a false type from step 3, and
    against every caller once `E262` builds.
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
  joins the list in its own commit. The rows W1 to W4 and mutants MW1 to MW4 land in this
  commit, and the guarantee line drops the first three doors; it keeps the fourth until
  `E262` builds.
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
| K2 | `recv-epoch-duplex`, then `nonce-fail` until stopped, at most 16385 calls | live 16383 times, stopped at the 16384th, the count printed; no stop by the 16385th reads red |
| K3 | `recv-epoch-chacha` at `ℓ_m` 4; admit at ciphertext 64 B and 65 B | `adm-ok`; `adm-long` |

**Load refusals,** each with a twin that loads and exits 42, so a refusal on an unrelated
cause reads red on its twin:

| row | program | expected | twin |
|---|---|---|---|
| L1 | a token returned out of one `open-epoch` as `R` and spent under a second open's key | refused | none: `R` cannot name `j`, so the twin is U1 |
| L2 | a seal stub spelled as `E246` step 4 spells `otk-chacha0`, given a key at `a` and a token at `b` (probe 7) | `type mismatch` | probe 8's form |
| L3 | a duplex token at `nonce-take-chacha` (probe 11) | `type mismatch` | probe 12's form |
| L4 | one token spent twice (probe 13); a cell closed, then passed to `nonce-next` (`e414-audit` probe 3) | `field binder usage mismatch`; `linear binder usage mismatch` | probe 13b's form; the close alone (`e414-audit` probe 3's twin) |
| L5 | a token and a cell each at ω (probes 14, 10) | `quantity omega` | U1 |
| L6 | a `CellDead` at `nonce-next`; a `CapDead` at `nonce-admit-duplex` (probe 16) | `type mismatch` | S2 and K2 |
| L7 | a `FailCap` at `nonce-take-chacha` (probe 20) | `type mismatch` | K3 |
| L8 | `open-child` with the parent token at another index (probe 19); and a token at `nm-chacha` in place of `nm-parent` | `type mismatch` | probe 18's form |

**Censuses.** C1, in the judge over `surface/parse` of `lib/ports/nonce.port`: exactly the
seven crossings at the types step 1 writes, each `=>`; the arms of `RawNext`, `RawAdmit`
and `RawFail` in the order the routines' tags assume, since a hand routine writes its tag
by number (`docs/arcs/lowering-and-emit-arc.md:675`); `RawTok` in no result but
`RawNext`'s; no crossing takes an `I64` beside a `RawCell` and `nonce-cell-new` takes
`Unit`, so no crossing sets a count or takes a stored mark (`records/author-calls.md:682`;
`docs/arcs/parts/crypto-primitives-K30.md:697-705`). C1 also reads the text of
`lib/lowering/tal/erase.chiral`'s `prim2lib-table` through `surface/parse`, importing
nothing of the compiler: exactly one row for `nonce-tok-take`, to `nb-id`. C2, over
`crypto/nonce-cell`'s signatures: of the five receiving opens, each read and counted,
no callback domain holds `NonceCell`; of the exports, each read and counted, none
returns `NonceTok` but `NextR`'s arm. C2 reads red below five receiving opens.

**Rows of step 3,** landing in its commit and run from it: W1 a token rebuilt at another
index (probe 9's form) refused; W2 a `CellDead` rebuilt as live (probe 17) refused; W3 a
fixture importing `ports/nonce` refused; W4 a fixture outside the drawing caller's reach
calling `open-epoch` refused. Each has a twin that loads as a listed identity. Their
mutants: MW1 `ntk` left unkept, W1; MW2 `ncl` left unkept, W2; MW3 the fixture added to
`ports/nonce`'s importer list, W3; MW4 the epoch opens' reach widened to the fixture, W4.
Their spelling follows `N54`'s and `N91`'s forms and is re-audited with step 3.

**No row passes on zero cases.** Each row names the lines it reads and reads red when any
is absent; K2 prints its count and reads red below 16384 crossings or without a stop by
the 16385th; C2 counts what it reads; a refused mutant edit empties that mutant's source
and reads red on every row, a failing gate, as `E392`'s front end does
(`docs/elements/specs/E392-every-extern-tree-calls-on-SPEC.md:376-377`). No row prints a
state other than passed or failed.

**Mutants, each run.** A mutant is a scratch `lib/` with one edit, and the subject, the
censuses and the fixtures are rebuilt over it by the shipped binary. That binary carries
the promoted `sys-lib` and `erase`, so an edit to `sys.chiral` reaches the subject rows
alone, and an edit to a `.port` or to `crypto/nonce-cell` reaches the censuses and the
fixtures. A mutant that changes an exported signature reddens its target row and every
row whose program calls that def, the set pinned whole when step 2 writes the fixtures,
as `E244` pins its row 2 mutant
(`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:186-190`).

| mutant | edit | red |
|---|---|---|
| MN1 | `next` writes `n` back (no advance) | S1 |
| MN2 | `next`'s end test removed (the word wraps) | S2 |
| MN3 | `next`'s end test at −2 | S2 |
| MN4 | `next`'s end arm built at tag 0 | S2 |
| MN5 | `close` writes 0 | S3 |
| MN6 | `RawNext`'s two arms reordered in the port | C1, U1, U2, U5 (the module reads the routine's tag 0 as the end) |
| MC1 | `fail` compares `cap < f + 1` | S4 |
| MC2 | `admit` skips the length test | S5 |
| MC3 | `admit` skips the stopped test | S4, S6 |
| MC4 | `fail-cap-close` writes 0 | S7 |
| MC5 | `erase`'s row routes `nonce-tok-take` to `nb-blen` | C1 |
| MK1 | `cap-chacha` divides by `lm` | K1 |
| MK2 | `cap-duplex` at 2^63 − 1 | K1, K2 |
| ME1 | `nonce-le64` writes the high word first | E1, U1, U2 |
| ME2 | `open-epoch` leaves the epoch out of the context | U3 |
| ME3 | `open-epoch` derives under the epoch-mode arm at `nm-duplex` (⚑ *2026-11-23: `d-epoch-mode nm-duplex`*) whatever `m` | U4 |
| ME4 | `open-child` leaves the parent value out | U5 |
| ML1 | `nonce-take-chacha` generic in `(0 m NonceMode)` | L3, U1, and each row whose program calls `nonce-take-chacha` |
| ML3 | `open-epoch`'s callback at the fixed index of its derivation in place of a binder | L1, L5 (its twin is U1), U1 to U4, and each row whose program calls `open-epoch` |
| ML4 | `open-child` takes the parent token at a second index | L8, U5 |
| ML5 | `CellDead` and `CapDead` replaced by the live types in the stopped arms | L6, K2, and each row whose program closes a dead handle |
| ML6 | `recv-epoch-chacha`'s callback given a `NonceCell` | C2, K3 |
| MP1 | the port gains `(extern nonce-cell-at (=> I64 RawCell))` | C1 |
| MP2 | `nonce-tok-take` declared `->` | C1 |

L2's refusal is the index's and holds at any consumer naming one `j` for both; its own
convicting mutant lands with each consumer (`E246` step 4, `E244` step 4). L7 is the
type head's and has no mutant here; C2 convicts a receiving cell. L4 and L5 rest on
`E242` (built) and the porttype's linearity, and a module edit that weakens either is
refused at load: `NonceTok`'s field at ω fails `load: linear field declared non-1: h`
(`e414-audit` probe 4), which would read red on every row, so they carry no mutant here.
MP2 is the one crossing declared `->` that loads: the six routed crossings declared `->`
are refused by `load-extern-honest` (`lib/module/loader.chiral:466-474`), and once `E274`
builds `nonce-tok-take` is refused too, so step 0 re-aims MP2 at another census clause.
MC5 convicts the routing's text; the routing's behaviour is U1's values at the promoted
binary, read through the take.

- **Baseline:** Phase 202 does not exist; no anchor of step 0 occurs.
- **Expected:** after step 1, S1 to S7 and C1 green, and MN1 to MN5 and MC1 to MC4 red on
  their subject rows, MN6, MC5, MP1 and MP2 red on C1; after step 2, the 26 rows of steps
  1 and 2 green and the 24 mutants each on exactly its set; after step 3, W1 to W4 green
  and MW1 to MW4 red on theirs.
- **Done when:** Phase 202 reads 30 passed, 0 failed, with all 28 mutants red on exactly
  their pinned sets; Phases 25, 58 and 61 green at their new pins and every other phase at
  step 0's reading.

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
| two calls on one cell racing | 362 | not reached: one thread and no handler running program code (§2); a port adding either owes the serialisation (§5) |
| a cell used after its close, or closed twice | 416, 415 | the cell is linear (L4, `e414-audit` probe 3); a forged handle meets the refusing close (S3) |
| a closed cell's word handed to a new cell | 416 | not reached: the arena frees nothing (§2) |
| a handle minted from a word by a false declaration | 686, 843 | the fourth door (§3): `E262` |
| a token spent beside another open's cell | 323 | no run-time tie between a token and a cell; the index refuses it (L1, L2) |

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
  - The cap per key across receiving opens. Each receiving open starts a count at zero,
    so a receiver that opens twice over one received epoch or parent value, a replayed
    frame among the ways, counts each open's failures apart under one key, and the
    ruled 2^-50 (`records/author-calls.md:683`) holds per receiving open. A receiver
    accepting each received epoch and parent value once is `K47`'s, with its replay
    window and its recovery (`docs/arcs/parts/crypto-primitives-K30.md:292-293`).
  - A thread, or a signal handler that runs program code: none exists (§2). A port that
    adds either owes the serialisation of `next` and `fail` on one cell.
  - The fourth door of §3, a compiler-known name declared at a false type: `E262`.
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
  - `:250-253`: `otk-chacha0-open` takes `(0 j KeyIx)`, its key as `(Key j)` from
    `recv-epoch-chacha` or `recv-child-chacha`, and `(1 f (FailCap j nm-chacha))`; it
    calls `nonce-admit-chacha` with the associated data's length and the ciphertext's
    length without its tag before the MAC, and `nonce-fail` on a mismatch. Its verdict is
    indexed by `j` and carries the handle back on every arm: a match and a live mismatch
    with the `FailCap`, a refused length with the `FailCap` from `adm-long`, and a
    stopped key with the `CapDead` from `adm-stopped` or `fail-stopped`. Being an indexed
    type other than a key, the verdict falls under `E214`'s census class for indexed
    handles (§2).
  - every name it takes from this element: `NonceTok`, `FailCap`, `CapDead`,
    `AdmitR` and `FailR` with their arms, `nonce-take-chacha`, `nonce-admit-chacha`,
    `nonce-fail`, `recv-epoch-chacha`, `recv-child-chacha` from `crypto/nonce-cell`;
    `nm-chacha` from `crypto/domain`.
  - `:363`, `:373`: the cap's value is `cap-chacha`; the design's site table holds the
    parcel's row (`docs/arcs/parts/crypto-primitives-K30.md:462-467`).
  - `docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:67`, `:208`,
    `:381`: `K30` is `E414`; step 4 waits on its step 3.
  - `:197`: `start` takes `(0 i KeyIx)`, `(Key i)` and `(1 t (NonceTok i nm-duplex))`,
    and `v` in `N = enc(u) ‖ v` is `nonce-take-duplex`'s 8 B. The receiving side holds no
    token: it starts from the received 8 B `v` under a key from `recv-epoch-duplex` or
    `recv-child-duplex`, and `unwrap` and `open` take `(1 f (FailCap i nm-duplex))`, with
    `nonce-admit-duplex` before the tag check and `nonce-fail` after a failed one, the
    handle carried back on every arm. A receiving start is a form the SPEC does not yet
    hold; its shape is `K19`'s and `E244`'s. Names taken: `NonceTok`, `FailCap`,
    `CapDead`, `AdmitR`, `FailR`, `nonce-take-duplex`, `nonce-admit-duplex`,
    `nonce-fail`, the two duplex receiving opens; `nm-duplex` from `crypto/domain`.
  - `docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:263-275`: the census
    class for indexed handles (§2), in whichever commit lands second.
  - `docs/elements/specs/E253-chacha20-held-requirements-2-3-SPEC.md:631`: `K30` is
    `E414`, specced.
  - `docs/arcs/enforcement-arc.md:1698`: `N91`'s consumer line for `E414` gains
    `ports/nonce`'s importer list beside the epoch open's reach.
  - `docs/elements/ledger.md:667`: the dependency cell gains `E207`, `E216` and `N53`;
    `K47` and `N2` are the drawing caller's, outside this element's build.
  - `docs/arcs/parts/crypto-primitives-K30.md`, to its next revisit: the mode in the label
    (`:627-628`), the epoch-mode arm and, with `K35` and requirement 7, the child arm,
    `NonceMode` in `crypto/domain` (§2); `nm-parent` and the parent form (`:477-484`,
    `:624`); the refusing close (`:729`); the duplex cap at 2^14 for both tags (`:443`) and
    its reading per receiving open (§5); the runtime as `TIFn`s (`:326-330`) under
    `E410`; the size, now about 850 lines over three steps.
  - `docs/arcs/parts/crypto-primitives-K35.md:242`: the epoch row's label column carries
    the mode, as `E207` already lists.
  - `docs/elements/specs/E410-checked-lower-level-blocks-hand-SPEC.md:159-164`: this
    element's six routines and its `nb-id` row join the either-order list.
  - `docs/elements/specs/E262-one-table-every-compiler-known-SPEC.md:336-337`: this
    element's seven names under whichever lands second.
  - `docs/arcs/parts/crypto-primitives-K47.md:195`, the replay window: a receiver opens
    each received epoch and parent value once per key, so a failure cap is per key (§5).
  - `docs/arcs/parts/crypto-primitives-K19.md:191`, owed by the design already.
- **Follow-on:** `E244` step 4, `E246` steps 4 and 5, `K58`'s part 5, `E253` step 4;
  `K47`'s link open, the drawing caller; `enforcement/N53`, `N54`, `N91`.
- **Related:** [[arcs/parts/crypto-primitives-K30]], [[arcs/crypto-primitives-arc]],
  [[working-discipline]], [[banks/attack-position]], [[banks/port]].

## 6. SPEC audit, 2026-11-23

**Verdict: PASS after 16 fixes**, no author-tier FLAG; `status: audited`. HEAD read at
`1745fe7a`. Two re-audit triggers stand, both stated in §3: step 2 when `K30`'s revisit
spells the two mode arms, step 3 when `N54` and `N91` are designed.

**Probes.** Four scratch programs, one at a time, through `bin/chirality run` at 512 MB,
peak 20 MB; sources in the session scratch (`e414-audit/`), unarchived.

| probe | the program | the loader |
|---|---|---|
| 1 | a local `(porttype RawTok)`, `(extern adopt-fd (=> I64 RawTok))` and `fd-close` at `RawTok`, a handle minted from 5 and closed | runs, exit 3 |
| 2 | `(extern adopt-fd (=> I64 (NonceTok kr nm-chacha)))` over a local record | `extern adopt-fd meets a transparent type at a hand routine` |
| 3 | probe 12's definitions; a cell closed, then passed to `next` | `load: linear binder usage mismatch`; twin, the close alone, exit 2 |
| 4 | probe 12 with `NonceTok`'s field at ω | `load: linear field declared non-1: h` |

**The routines on paper.** One thread and no handler running program code
(`lib/lowering/tal/sys.chiral:739-743`, `lib/lowering/tal/sys.chiral:858`), so two takes never interleave. A `next` at
2^64 − 2 hands out −2 and writes −1; at 2^64 − 1 it answers the end and returns the cell
(S2). A take after close and a second close are refused by the cell's linearity (L4,
probe 3), and a forged handle meets the refusing close (S3). A stale or guessed cell id
reaches a routine only by a false declaration of a compiler-known name (probe 1), the
fourth door, ended by `E262`. A token beside another open's cell is refused by the index
(L1, L2); the routines tie no token to a cell at run time, by design. The arena frees
nothing (`lib/lowering/tal/sys.chiral:858-859`), so no closed cell's word reaches a new cell.

**Fixes.**

1. **The mode's position** (§2, §3 step 2, §4 ME3). `E207`'s re-audit decided the label
   (`docs/elements/specs/E207-domain-separator-SPEC.md:923-940`; ⚑ *2026-11-23: now `docs/elements/specs/E207-domain-separator-SPEC.md:961-978`*); the SPEC built the
   design's context form. Now a refusal reported to `K30`'s revisit: `NonceMode` in
   `crypto/domain`, the epoch-mode arm and the child arm, contexts the epoch and the
   parent value alone, `open-child` without a caller's label, step 2 waiting on the arms.
2. **Below the checker** (§2, step 0, step 1). No checker reads a hand `TIFn`. The six
   and the `nb-id` row join `E410`'s set by whichever lands second, as `E393`'s four do
   (`docs/elements/specs/E410-checked-lower-level-blocks-hand-SPEC.md:159-164`); the rows
   in `E262`, `E274`, `E300`, `E359`, `E360`, `E366`, `E388` follow `E392`, `E393` and
   `E406`'s rule.
3. **The fourth door** (§2, §3, step 2's guarantee line, Shard 7, §5). Probes 1 and 2.
4. **Waiting rows** (§2, §3 step 3, §4). The suite adds the last tally line alone
   (`tools/test/run-tests.sh:142-146`) and no gate prints a waiting state; W1 to W4 land
   in step 3's commit with MW1 to MW4, the form `E212` uses
   (`docs/elements/specs/E212-output-length-security-parameter-every-SPEC.md:68`).
5. **A mutant nothing ran.** MC5 edited `erase`, which neither the subject nor a fixture
   built by the shipped binary reads; it is now a C1 clause over the table's text.
6. **Subject mutants' reach.** An edit to `sys.chiral` reaches the subject alone, as in
   `E392`'s table (`docs/elements/specs/E392-every-extern-tree-calls-on-SPEC.md:350-351`):
   MN1, MC1 and MC2 lose U1, U2, K2 and K3.
7. **MN6.** The subject reads the routine's tags, so S1 and S2 stay green; C1 now pins
   the raw sums' arm order, and the set is C1, U1, U2, U5.
8. **ML2 was refused at load** (probe 4), red on every row. Dropped; L4 and L5 rest on
   `E242`, as L7 rests on the type head.
9. **MP2.** A routed crossing declared `->` is refused by `load-extern-honest`
   (`lib/module/loader.chiral:466-474`), red on every row; re-aimed at `nonce-tok-take`,
   re-aimed again at step 0 if `E274` has built.
10. **Signature mutants' sets.** ML1, ML3, ML4, ML5 and ML6 change exported types, so
    every fixture calling the def reddens; sets pinned whole on `E244`'s form.
11. **Zero cases.** K2 bounded at 16385 calls (MK2 would never stop); C2 counts the
    receiving opens and the exports it reads.
12. **L4 and Shard 7.** L4 gains the cell used after its close (probe 3); five routine
    cases join the attack table.
13. **The cap per receiving open** (§3 step 2, §5). A second receiving open over one
    received value starts a second count under one key; the per-key reading is `K47`'s.
    The ciphertext length passed to the admit excludes the tag; the admit tests the stop
    before the length.
14. **Citation drift.** `run_phase` lines reach 201 at `tools/test/run-tests.sh:448`.
15. **Build host.** Step 1's build rule names shredtower and `remote.sh`.
16. **Consumers' lines** (§5). `E246`'s verdict indexed and carrying the handle on every
    arm, the admit's two lengths, the names it takes; `E244`'s receiving start, which
    holds no token; `NonceMode` from `crypto/domain`; owed lines added at
    `docs/arcs/parts/crypto-primitives-K35.md:242`,
    `docs/elements/specs/E410-checked-lower-level-blocks-hand-SPEC.md:159-164`,
    `docs/elements/specs/E262-one-table-every-compiler-known-SPEC.md:336-337` and
    `docs/arcs/parts/crypto-primitives-K47.md:195`.

**The four points the SPEC writer decided.**

| point | ends |
|---|---|
| the parent form, `nm-parent` | proper and kept. `E216` lets only a `Node` derive, and `derive-node` and `derive-key` make the same bytes from one label, parent and context (`docs/elements/specs/E216-derivation-hierarchy-key-held-by-SPEC.md:176-181`), so the mode's third value is what keeps a parent node apart from either sealing key. It rides in the label now (fix 1) |
| the duplex cap at 2^14 under both tags | proper. `S · 2^-64 ≤ 2^-50` gives `S ≤ 2^14`; at a 16 B tag 2^14 gives 2^-114. `TagLen` holds `t64` and `t128` alone (`docs/elements/specs/E207-domain-separator-SPEC.md:95-96`), so 2^14 is sound at either; it binds per receiving open (fix 13) |
| close writes the refusing state | proper. Linearity leaves no handle after a close; a forged one (the fourth door) meets the end, where a zeroed word would read as a fresh cell |
| `(cat C)` | agrees. `crypto/nonce-cell` is typed over a runtime cell whose routines no checker reads, the bridge of `docs/definitions/axis-typeability.md:25-29`; `crypto/otk` at `(cat A)` takes its token through a typed connector, the twin pattern of `docs/definitions/splitting-law.md:36-49`; the fence reads a module's own externs alone (`lib/module/loader.chiral:217-221`, `lib/module/loader.chiral:301-303`), and the port floor carries the same line (`lib/ports/ports.chiral:55`) |

**Charter.** 1: every §2 span opened at HEAD; one drifted (fix 14). 2: one refusal the
SPEC had not reported (fix 1); every target opened. 3: three steps, each one commit;
step 1 carries the build rule and the host. 4: 30 rows (26 through step 2), 28 mutants
(24 through step 2), each set read against what the run reaches; none equivalent, each
changes a printed line or a load result. 5: every `E#` named is minted.

**Prior art.** Unchanged from §2, plus `E207`'s note that NIST SP 800-108 separates a
label from a context, unpinned there and owed to `research`. Query run over
`records/findings.md` headings for `race`, `thread`, `reentr`, `signal`, `label`, `KDF`:
none prices a counter cell under threads or places a mode in a KDF label; how published
libraries serialise a nonce counter across threads is owed with the fork's research.
