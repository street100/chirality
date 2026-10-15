---
element: E251
slug: keccak-state-map-keccak-f
title: "**The Keccak state map: a Keccak-f[1600] state's 200 bytes and E205's 25 named lanes, lane x + 5y at byte 8(x + 5y), in one module**"
design: arcs/parts/crypto-primitives-K73.md
status: audited
updated: 2026-10-15
---

# E251 SPEC: **The Keccak state map: a Keccak-f[1600] state's 200 bytes and E205's 25 named lanes, lane x + 5y at byte 8(x + 5y), in one module**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/crypto-primitives-K73.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

## 1. Deliverable

- **After this runs:** `lib/crypto/keccak-state.chiral`, `(module crypto/keccak-state (cat A) (alt upper))` over `crypto/keccak-p`, holds the one statement of FIPS202:17's map between a Keccak-f[1600] state's 200 bytes and E205's 25 named lanes, lane `x + 5y` at byte `8(x + 5y)`, in four defs. `ks-xor-in` XORs `len` source bytes from `src-off` into the state from byte `pos`; `ks-xor-byte` XORs the low byte of an `I64` at `pos`; `ks-out` returns the state's bytes `[pos, pos + len)`; `ks-out-xor` returns them XORed with `len` source bytes from `src-off`. A whole lane moves by E250's `(load-le 64 bs off)` and `(store-le x)`; a lane across a range end folds its bytes by `bget` into literal shifts. The state is taken at quantity 1. An absorb builds `KeccakSt` once and allocates no `Bytes`; a read returns its bytes beside the rebuilt state in `KsOut`. At entry each def calls E252's `range-guard` (`crypto-primitives/K74`) on its state range against 200, and `ks-xor-in` and `ks-out-xor` again on the source range against `(blen src)`, each result consumed. Phase 52 shows all of it against KECCAKIV1600:865, `:868-872` and `:1666`, each mutant red.
- **Chosen shape:** Shape B in home H2, the design's call (`docs/arcs/parts/crypto-primitives-K73.md:171-177`): byte positions and lengths, XKCP's surface, in a module of its own so E205's audited SPEC and phase 38 stay untouched (decisions 1 to 3, `:181-183`). The partial lane is written out per byte offset, eight arms with literal shifts (decision 4, `:185`). The bound is E252's range guard at each def's entry (decision 5, `:186`, under `docs/decisions/decision-state-map-range-guard.md` §4). Quantity 1 and `KsOut` (decision 6, `:187`), the `ks-` names (decision 7, `:188`).
- **Non-goals:** the guard itself, its lowering and its gate (`E252`, from `crypto-primitives/K74`); the fail routine, its status and its line (`E176`'s SPEC); `KeccakSt` and the permutation (`E205`); the load and store (`E250`); moving `E206`'s and `E244`'s byte layers onto these defs (their SPECs, §5); the loaded bytes' secrecy (`K68`, `KL1`, decision 10); a second representation's map (`K14`, `K51`, decision 11); a refinement that lets a proven call shed the guard (`enforcement/N18` to `N22`, the note §5); `St`'s constructor under `N54` (decision 3a).

## 2. What the code forces

Read 2026-10-15 at `55da4913` against the live files, the audited SPECs of E205, E245, E248 and E250, and K74's design (`docs/arcs/parts/crypto-primitives-K74.md`, written, its DESIGN audit since PASS at `bdf63e67` and the row minted `E252` at `e8ff9a84`). None of `KeccakSt`, `load-le`, `store-le`, `range-guard` or `pin-open` is built, so a row that names one reads the line that specifies it. One probe ran on the tracked `bin/chirality-bin` through `tools/test/judge.sh`'s `judge_build`, in a scratch directory outside the tree, removed after.

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| the home and its imports | `(module crypto/keccak-state (cat A) (alt upper))` importing `prelude/prelude` and `crypto/keccak-p`, and a `(cat A)` module casing another's constructor (decision 3) | probed at the design audit, exit 42 (`K73.md` §7, decision 3a); every constructor leaves its module today (`lib/module/loader.chiral:207-212`) | agrees |
| the state type | `St`, *"25 fields of `Bits 64` named by coordinate"* (`K73.md:48`) | E205 SPEC step 2 now declares `KeccakSt`, constructor `keccak-st` (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:165-174`, CP-62, PRB-121). The step names the fields by coordinate and fixes no order. A constructor is applied and cased by position (`lib/lowering/upper/lower.chiral:158-161` shows the form) | constrains: every construction and case in the module and the fixture follows the field order E205 step 2's landed declaration gives, each field's coordinates read from its name. The text below writes the binders `a<x><y>` in `x + 5y` order and stands for that order. The fixture's lane printer, the oracle of G1, prints by the same names in `x + 5y` order, the order E205 step 5 prints (`:210`) |
| the state at quantity 1 through a read | a read returns the state beside its bytes in `KsOut`, `(1 s St)` (decision 6) | **probed 2026-10-15:** a def `(-> (1 s Tq) Rq)` that cases `s` and returns `s` in a quantity-1 field is refused `load: linear binder usage mismatch`; the same def returning `(tq a b)`, rebuilt from the case's binders, builds and exits 42; one that returns `s` uncased exits 42. A read must case the state to reach its lanes | constrains: `ks-out` and `ks-out-xor` rebuild `KeccakSt` from their 25 binders, one construction per read beside the output. The design counted the reads' output alone and now counts one construction per read (`K73.md:136-140`, `:194-196`, `c9b40457`). A construction is one arena cell of `8(1 + fields)` bytes (`lib/lowering/x64/mach.chiral:517`): 208 B for `KeccakSt`, 24 B for `KsOut`, probed at the SPEC audit (§6). G9 records it, and §5 owes `E244` the count |
| the load and store | `(load-le 64 bs off)` typed `(-> Bytes I64 (Bits 64))`, `(store-le x)` typed `(-> (Bits 64) Bytes)` (`E250` SPEC:18-24, `:188-189`) | the width is a bare literal: `bits-lit-width` reads `(t-lit-i w)` alone and refuses an annotated width `jg-bits-width-arg` (`E250` SPEC:58, the 2026-10-15 flag from E245 SPEC §12) | agrees: `64` is written bare at the one load site |
| `bslice` | a read slices the overlap of a stored lane (Shape B) | `(bslice cell start end)`, the third argument the end (`lib/prelude/prelude.chiral:98`; `lib/lowering/tal/bytes.chiral:150-159`) | constrains: the read slices `(bslice (store-le lane) (- lo base) (- hi base))`, `hi` an end |
| a shift count at `Bits` | literal counts alone (decision 4) | a count naming a binder of its def is refused (`docs/elements/specs/E245-spelled-width-family-bits-n-SPEC.md:160`, C7; `docs/arcs/parts/crypto-primitives-K66.md:236`) | agrees: each of the eight arms in the fold and in the byte helper writes its shift as a literal, 0 to 56 |
| a byte value | `ks-xor-byte` XORs *"one byte"* (Shape B; decision 2) | the argument is an `I64`. The tree's one-byte writers take its low byte: `bput-u8` (*"single byte is that low byte"*, `lib/lowering/tal/bytes.chiral:605-610`), `cc-b1` and `pm-b1` by `(bslice (pack-u32 b) 0 1)` (`lib/crypto/chacha.chiral:160`; `lib/crypto/prim.chiral:36`). XKCP types it `unsigned char` (HXXKCP:153 *"void KeccakP1600_AddByte(KeccakP1600_plain8_state *state, unsigned char byte, unsigned int offset)"*). Unmasked, bits 8 and up of a value past 255 land in the lane's next byte | constrains: `ks-xor-byte` places `(i64->bits (bandi b 255))`, the tree's and XKCP's reading. A row (G6m) and a mutant (M-BMASK) carry it. Decision 2 now states it (`K73.md:182`, `c9b40457`) |
| the guard | `K74`'s range guard, by role, its name and lowering `K74`'s (decision 5) | K74's design spells it `(extern range-guard (-> I64 I64 I64 I64))` in `lib/prelude/prelude.chiral` after `bslice`, arguments `lim pos len`, returning `len` (`K74.md` §5, decision 1), lowered inline as four signed compares, `pos ≥ 0`, `len ≥ 0`, `pos ≤ lim` and `len ≤ lim − pos` (decisions 2 and 5), each failure ending through `E176`'s routine naming `range-guard` and the bound `pos`, `len` or `end` (decision 4) | constrains: the defs spell it `range-guard` and reach it through `prelude/prelude`, no further import. The spelling is K74's decision 1, audited PASS and minted as `E252`; should `E252`'s SPEC move it, this SPEC's spelling follows by a doc edit and no step changes shape |
| what the line names | the line names the guard and the bound (G8) | K74 decision 4: the line names neither the calling def nor which of a def's two guards failed; whether a line names its caller is `E176`'s SPEC's | agrees with the design's G8 trace: with a def's state guard removed, `(0, −1)` reaches its source guard, which ends naming `len` as the state guard would, so M-NOGUARD-XI and M-NOGUARD-OX are green there (`K73.md:288`). A G8 row tells the defs apart by being a run of its own |
| the optimizer and M-DROP | an unread guard is an `i-prim` that `droppable?` drops (`lib/lowering/upper/optimize.chiral:170`), and `dead-fix` then drops the state guard (`K73.md:289`, as the design first read it) | the shipping path runs `fold` alone: `opt-tfns` (`lib/lowering/compile-back.chiral:243-247`), *"`dead` IS EXCLUDED BY MEASUREMENT"* (`:222`); `fold` passes a three-source prim through (`optimize.chiral:76`, `:82-93`). K74 measured unread prims running (`K74.md` §2, probes P1 and P2) | constrains: M-DROP is equivalent on the tracked compiler, as K74 decision 3 states and the design now records (`K73.md:289`, `c9b40457`). This SPEC drops it and cites E252's G7 (`K74.md` §6), the survives-the-optimizer row, whose M-DCE wires `dead` and turns its unread row red. The consumption stays: each guard's result is the length the next step reads. `E17` wiring `dead` is a `revisit` trigger for this choice |
| a mutant's edit | one edit of `lib/crypto/keccak-state.chiral` per mutant (`K73.md:232-235`) | `edit` counts the lines holding the needle, refuses any count but 1, and replaces the first occurrence on that line (`tools/test/pin.sh:49-57`; `tools/test/gate-judge.sh:45-54`). One edit a mutant (`pin.sh:82-96`) | constrains, five ways. (i) The map's arithmetic, `K = x + 5y`, is one def, `ks-ix`, called by every lane helper with literal coordinates, so M-5XY-BOTH, *"the transpose in every def"*, is one edit of `ks-ix`. (ii) Each lane helper binds its lane's base `8K` under a name of its own, so M-5XY and M-5XY-OUT each edit one helper. (iii) Each def binds its guard results under names of its own, so each guard line is unique. (iv) The head arm and the tail arm of the lane helper sit on lines of their own, each beside its own guard, `(<i ibase pos)` and the `cond`'s `else`: the two expressions are one text, so a needle naming the expression alone matches both lines and is refused. (v) M-BREV and M-JSHIFT become one-arm edits: the design's M-BREV, *"the byte at shift `8(7 − p mod 8)`: red at 0 and 7"*, needs eight edits, so here it is arm 0's shift made 56, red at `p` 0, 8 and 192; M-JSHIFT is arm 0's shift made 8, red at (0, 0, 1) as the design reads |
| a child's input | the fixture makes every call and the judge reads its output (`K73.md:225-235`) | a child runs with no argument and the judge's stdin already read (`lib/evidence/gate-judge.chiral:135-137`); a path reaches it baked into a scratch copy of its source (`tools/test/pin.sh:61`, `:69`); a judge may write a file its child then reads (`docs/elements/specs/E249-keccak-p-1600-inverse-steps-SPEC.md:63-64`) | constrains: the fixture carries `(def e251-pin Str "")`, `(def e251-out Str "")` and `(def e251-mode Str "")`, filled by the front end's `edit`. The judge writes the mode file before each run, at a path inside the `scratch` directory the front end hands it, the one place `gj-write-path` writes (`lib/evidence/gate-judge.chiral:372-373`) |
| large records | the fixture's output, about 8 KB, routed through `gj-write-path` if past PRB-118's few lines (`K73.md:235-239`) | `gj-write-path (=> Str Str I64)` writes a whole file (`lib/evidence/gate-judge.chiral:374-375`), `gj-read-path` reads one (`:87`); PRB-118 open (`records/lenses/problems.md:1658-1668`) | constrains: every record goes to `e251-out`, about 64 lines, about 50 of them a state or 200-byte record of up to 430 characters, about 22 KB, estimated from §4's rows; stdout carries `recs-file <rc>`, the G8 markers and `end`. No measurement threshold is needed |
| printing a lane | the fixture prints 25 lanes | `i64->str` faults on the minimum `I64` (PRB-78, cited at E205 SPEC:66); E205 prints by nibble (`:71`, `:124`) | constrains: the fixture prints each lane as 16 lowercase hex digits by nibble, `bits->i64` then `shri` and `bandi`, and each byte as two |
| the pins | the judge reads every vector from its pin line (`K73.md:229-230`) | `pin-open (=> Str Str PinR)` (E248 SPEC:211-221, step 4); `pin-state (-> PinLines I64 PinBytesR)`, 200 bytes (`lib/evidence/pin-text.chiral:278-280`); `pin-word64 (-> Str PinWord64R)` (E248 SPEC:138, step 2). KECCAKIV1600 carries `sha256: db0947545a5d91c20b2105aac75fac430deafe0ccaecb660af60044244df30d4` (`.planning/sources/KECCAKIV1600.meta`); `:865` is 200 spaced bytes, `:868-872` five words a line, `:1666` 200 bytes | agrees. The fixture reads the same file through `pin-lines`, `pin-state` and `pin-word64`, the route of E248's probe (`tools/test/samples/e248_text_probe.chiral:9-16`), and echoes what it read; the judge's I1 compares the echo with its own `pin-open` reads. The design's alternative, literals under CP-39 (`K73.md:241-242`), takes 600 hand-copied bytes and a hex parser in the fixture; the path route copies none |
| names | the `ks-` prefix free (decision 7) | E249 declares `(data KStep () (ks-theta) (ks-rho) (ks-pi) (ks-chi) (ks-iota))` in `lib/evidence/keccak-inv.chiral`, specced (`docs/arcs/parts/crypto-primitives-K72.md:73`; E249 SPEC:56); names are global across a blob (`enforcement/N53`) and a constructor of another type is refused (`K73.md:58`) | constrains: no helper here takes those five names. The defs, `KsOut`, `ks-o` and the helpers below collide with nothing. One prefix now leads two families in two modules, Keccak steps and the state map; §5 records it |
| `I64` operation names | `bandi`, `bori`, `shli` and the rest (decision 7) | E245 step 2c renames the colliding externs (`docs/decisions/decision-bits-op-names.md` §4) | agrees: the module and fixture are written after E245 step 2c |
| a mutant's build | the fixture over a scratch `lib/`, `JB_LIB` and `CHIRALITY_NO_CACHE=1` (`K73.md:232-235`) | `pin.sh`'s probe builder resolves `${JB_LIB:-$REPO/lib}` (`:70`), the resolve cache is per shell (`bin/chirality-resolve.sh:80-82`), and each mutant sets both (`pin.sh:88`) | agrees: the front end takes `pin.sh`'s `probe` and `mutant` form, the fixture in the probe's place |
| the compiler's closure | outside it, no generation (`K73.md:224`) | `crypto/` modules sit outside the closure; E205's C1 checks the closure blob holds no `(module crypto/` (E205 SPEC step 1N, `:162`) | agrees: no `lib/` edit here reaches the closure, so no step builds a generation. X2 below checks it for this module |

- **Constraints carried into §3:** the spelling `KeccakSt`, `keccak-st`, and E205 step 2's field order; each read rebuilds the state; `bslice` takes an end; the low byte by `bandi b 255`; `range-guard` from the prelude, every result consumed, M-DROP dropped; `ks-ix` the one statement of `x + 5y`, a base binder per helper, guard binders per def, the head and tail arms on lines of their own; the three baked defs and the mode file; records to `e251-out`; nibble printing; the five `ks-` step names avoided.
- **Refusals:** none. Every target admits Shape B in H2.

**Prior art.** XKCP's SnP interface is the surface (HXXKCP:153-187, :355-375, FD-76's pin) and the Motorist reaches the state through it alone (KEYAKMOTOR, FD-132's pin); FD-139 (`records/findings.md:4508`) reads its bound handling, FD-137 (`:4473`) Go's and Rust's out-of-line bounds routine. The one fork this SPEC adds, the byte value, follows HXXKCP:153's `unsigned char`, pinned under FD-76 and read here for the first time; no FD row states it. Still owed, as decision 9 says (`K73.md:190`): an FD row reading HXXKCP:153-187, :355-375 and the Motorist's calls as the state map's surface, now with `:153`'s byte type, and XKCP's optimized 64-bit `AddBytes`, unpinned. No search ran for a published read that rebuilds a linear state; the probe settles it in this tree.

## 3. Change plan (ordered, commit-sized)

Every target is outside the compiler's closure: `lib/crypto/keccak-state.chiral`, a fixture under `tools/test/samples/`, a judge under `prog/`, a front end and one `run_phase` line. No step builds a generation. Each step's gate runs the whole phase, and every mutant landed earlier keeps its row with its red set re-pinned whole at the later step, since new rows may redden it.

**The module's shape, for both steps.** `KS-BYTES I64 200`, the module's one state-size constant. `KS-EMPTY Bytes`, `(bslice (pack-u32 0) 0 0)` as `cc-empty` (`chacha.chiral:53`). `(data KsOut () (ks-o (b Bytes) (1 s KeccakSt)))`. `ks-ix (-> I64 I64 I64)`, `(+ x (* 5 y))`. Each def takes `(1 s KeccakSt)` first. Binders here are illustrative where §2 forces only their distinctness.

**Waits and order.** Nothing builds before `E252` (`crypto-primitives/K74`): every def's entry calls `range-guard`, and a def without it is the silent short result `docs/decisions/decision-state-map-range-guard.md` §3 (c) eliminates and its §4 *"Proper or not at all"* refuses as an interim. Before `E250` step 3, step 1 can: `ks-xor-byte` neither loads nor stores, and `ks-out` stores alone, by `E250` step 2, which builds ahead of the fail routine (`E250` SPEC:159-163). `E252` and `E250` step 3 each wait on `E176`'s routine as its own commit and on `E176`'s SPEC, not yet written, fixing the naming form (`K74.md` §6, Waits on; `E250` SPEC:163-170), so the window between them is open only if `E252` builds first. Should `E250` step 3 land first, steps 1 and 2 may land as one commit.

### Step 1: the module, `ks-xor-byte` and `ks-out`, and phase 52
- **Waits on:** `E205` step 2 (`KeccakSt`, `keccak-st`), after its step 1N; `E245` steps 1 to 4 in `:214-215`'s order, step 2c's names among them; `E247` steps 1 to 3 (`Bits 64` lowered); `E250` steps 1 and 2 (`store-le`); `E248` steps 2 and 4 (`pin-word64`, `pin-open`); `E252` (`crypto-primitives/K74`) built, and through it `E176`'s routine commit and naming form.
- **Target:** new `lib/crypto/keccak-state.chiral`: the header, `KS-BYTES`, `KS-EMPTY`, `KsOut`, `ks-ix`, `ks-byte-in`, `ks-xor-byte`, `ks-lane-bytes`, `ks-out`. New `tools/test/keccak-state.sh`, `tools/test/samples/e251_keccak_state_fixture.chiral`, `prog/gate-keccak-state.chiral`. `tools/test/run-tests.sh`: one line.
- **Change:**
  - `ks-byte-in (-> (Bits 64) I64 I64 I64 (Bits 64) (Bits 64))`, `(lane x y p bb)`: binds `bbase` to `(* 8 (ks-ix x y))` and `j` to `(- p bbase)`; when `(<=i 0 j)` and `(<i j 8)`, a word `w` from eight arms on `j`, arm `j` `(shl bb 8j)` with `8j` its literal, and the lane `(bxor lane w)`; otherwise `lane`.
  - `ks-xor-byte (-> (1 s KeccakSt) I64 I64 KeccakSt)`, `(s pos b)`: `(let (rxb (range-guard KS-BYTES pos 1)) (let (pxb (- (+ pos rxb) 1)) …))`, the guard's `1` read into the position as decision 5 fixes; `bb` is `(i64->bits (bandi b 255))`; the state cased once and rebuilt once, field `(x, y)` `(ks-byte-in a<x><y> x y pxb bb)`.
  - `ks-lane-bytes (-> (Bits 64) I64 I64 I64 I64 Bytes Bytes)`, `(lane x y pos end acc)`: binds `obase` to `(* 8 (ks-ix x y))`, `lo` to `(max pos obase)`, `hi` to `(min end (+ obase 8))`; when `(<i lo hi)`, `(bcat acc (bslice (store-le lane) (- lo obase) (- hi obase)))`, else `acc`.
  - `ks-out (-> (1 s KeccakSt) I64 I64 KsOut)`, `(s pos len)`: `(let (no (range-guard KS-BYTES pos len)) (let (eo (+ pos no)) …))`; the state cased once; the bytes a chain of 25 `ks-lane-bytes` calls in ascending `K`, from `KS-EMPTY`; the result `(ks-o bytes (keccak-st a00 … a44))`, rebuilt from the binders (§2).
  - The fixture, the judge and the front end, §4's shape, with the rows of step 1 and their mutants. The line `run_phase 52 "the Keccak state map (E251)"   keccak-state.sh`, placed after the highest phase line present when it lands, phase 51's (`E250`) where that has landed, else phase 50's (`run_phase 50` in `tools/test/run-tests.sh`, `:401` at `e8ff9a84`).
- **Rows:** P1, J1, I1, X1, X2; G2, G2π; G6, G6m and the pad law; G8's `ks-out` and `ks-xor-byte` rows; G9's A-XB, A-ST and the `ks-out` records.
- **Mutants:** M-5XY-OUT, M-SBE, M-5XY-BOTH, M-BREV, M-BX, M-BMASK, M-NOGUARD-O, M-NOGUARD-XB, M-SWAP, M-LIM.
- **Size:** M. About 75 module lines; the fixture about 140, the judge about 330, the front end about 90; estimated on `prog/gate-pin.chiral`, `tools/test/pin.sh` and `K73.md:214-224`.

### Step 2: `ks-xor-in` and `ks-out-xor`
- **Waits on:** step 1 and `E250` step 3 (`load-le`).
- **Target:** `lib/crypto/keccak-state.chiral`: `ks-fold`, `ks-lane-in`, `ks-xor-in`, `ks-lane-ox`, `ks-out-xor`. The fixture, the judge and the front end: the rows and mutants of this step.
- **Change:**
  - `ks-fold (-> Bytes I64 I64 I64 I64 (Bits 64))`, `(src so pos end base)`: the `bor` of eight arms, arm `j` a literal: when `(<=i pos (+ base j))` and `(<i (+ base j) end)`, `(shl (i64->bits (bget src (+ so (- (+ base j) pos)))) 8j)`, else `(i64->bits 0)`. Every branch reads `pos`, `end`, `so` and `base` alone (decision 10).
  - `ks-lane-in (-> (Bits 64) I64 I64 Bytes I64 I64 I64 (Bits 64))`, `(lane x y src so pos end)`: binds `ibase` to `(* 8 (ks-ix x y))`. Whole, when `(<=i pos ibase)` and `(<=i (+ ibase 8) end)`: `(bxor lane (load-le 64 src (+ so (- ibase pos))))`. Disjoint, when `(<=i (+ ibase 8) pos)` or `(<=i end ibase)`: `lane`. Otherwise across an end: the head arm, when `(<i ibase pos)`, `(bxor lane (ks-fold src so pos end ibase))`, and the tail arm, `else`, the same expression, each on one line with its guard (§2, (iv)).
  - `ks-xor-in (-> (1 s KeccakSt) Bytes I64 I64 I64 KeccakSt)`, `(s src src-off pos len)`: `(let (nxi (range-guard KS-BYTES pos len)) (let (mxi (range-guard (blen src) src-off nxi)) (let (exi (+ pos mxi)) …)))`, the state guard first, its result the source guard's length, the source guard's result the walk's (decision 5); the state cased once and rebuilt once, field `(x, y)` `(ks-lane-in a<x><y> x y src src-off pos exi)`.
  - `ks-lane-ox (-> (Bits 64) I64 I64 Bytes I64 I64 I64 Bytes Bytes)`, `(lane x y src so pos end acc)`: `(ks-lane-bytes (ks-lane-in lane x y src so pos end) x y pos end acc)`.
  - `ks-out-xor (-> (1 s KeccakSt) Bytes I64 I64 I64 KsOut)`: `ks-xor-in`'s two guards under binders `nox`, `mox`, `eox`; the bytes a chain of 25 `ks-lane-ox` calls from `KS-EMPTY`; the result `(ks-o bytes (keccak-st …))`, the state rebuilt unchanged. Crypt as `ks-out-xor` then `ks-xor-in` is correct both ways (`K73.md` §7).
- **Rows:** G1, G3, G4, G5, G7; G8's `ks-xor-in` and `ks-out-xor` rows; G9's A-XI and the `ks-out-xor` records.
- **Mutants:** M-5XY, M-BE, M-TAIL, M-HEAD, M-JSHIFT, M-OFF, M-NOX, M-CLOBBER, M-OXN, M-OXOFF, M-NOGUARD-XI, M-NOGUARD-OX, M-NOSRC-XI, M-NOSRC-OX, M-SRCPOS, M-BCAT; M-LIM and M-5XY-BOTH re-pinned.
- **Size:** M. About 75 module lines, about 80 fixture lines, about 170 judge lines, about 40 front-end lines.

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same
> blob until two consecutive agree, a non-empty check before every `cmp`, a stop
> at `C4`. A comment-only edit counts. Neither step here touches the compiler's
> closure (§2, X2), so neither builds a generation.

## 4. Conformance gate

**The shape.** E208's native floor. `tools/test/keccak-state.sh` builds and judges nothing, on `tools/test/pin.sh`'s form: it bakes `e251-pin` (`.planning/sources/KECCAKIV1600.txt`), `e251-out` and `e251-mode` into a scratch copy of the fixture, builds it with `$CC` over `${JB_LIB:-$REPO/lib}`, builds each mutant fixture over a scratch `lib/` with one edit to `lib/crypto/keccak-state.chiral` under `JB_LIB` and `CHIRALITY_NO_CACHE=1`, builds the judge through `judge_build`, and hands it `probe`, `pin`, `mode`, `scratch` and one `mut <name> <elf> <base> <edited>` line each on stdin. The judge, `prog/gate-keccak-state.chiral`, entry `gate-keccak-state-main`, imports `evidence/gate-judge`, `evidence/expect`, `evidence/pin` and the prelude, and no `crypto/` module; it runs every child through `gj-run` and reads `e251-out` through `gj-read-path`. The fixture imports `prelude/prelude`, `prelude/list`, `prelude/string`, `ports/ports`, `evidence/gate-judge`, `evidence/pin-text`, `crypto/keccak-p` and `crypto/keccak-state`, and makes every call.

**The fixture's runs.** It reads the mode file's first line. Mode `all` makes every call of G1 to G7, G8's in-range rows and G9, writes each record to `e251-out`, one a line, and prints `recs-file <rc>` and `end`. A G8 failing mode, one per row, prints `before <row>`, makes its one call, prints a byte of the result so the result is read, then `after <row>`. A state record is the 25 lanes printed by the fixture's own case on `KeccakSt`, 16 hex digits each in `x + 5y` order; a bytes record is the read's bytes, two hex digits each.

**The judge's oracles.** Lanes: the published words of `:868-872` through `pin-word64`, and for any expected byte image, lane `K` is bytes `8K` to `8K + 7` with their hex pairs in reverse order, as text. J1 checks that reversal against the published words, so the judge's oracle is itself checked once. XOR on bytes is the judge's own `bxori` over `I64`.

| row | what | expected |
|---|---|---|
| P1 | `pin-open` on KECCAKIV1600 with its carried digest | `pin-ok` |
| J1 | the judge's reversal of `:865` | equals `:868-872`'s 25 words through `pin-word64` |
| I1 | the fixture's echo of `:865`, the 25 lanes it built from `:868-872` printed by its case, and `:1666` | each equals the judge's read |
| X1 | the judge's closure keys | none under `crypto/` (E248 step 4's X3 form) |
| X2 | the compiler's closure blob | holds no `crypto/keccak-state` key |
| G1 | zero state, `ks-xor-in` of `:865` at 0 for 200 | the 25 lanes equal `:868-872` |
| G2 | a state built by the fixture's `keccak-st` from `:868-872`'s lanes, `ks-out` at 0 for 200 | the bytes equal `:865` |
| G2π | the map against E205's own coordinates: zero state, `ks-xor-byte` of `:865`'s byte 8, `8A`, at 8, lane `(1, 0)`; E205's `pi` (its step 2); `ks-out` at 0 for 200 | byte 80, lane `(0, 2)`, is `8A` and every other byte 0: FIPS202:23 *"[x, y, z]= A[(x + 3y) mod 5, x, z]"* takes `A′[0, 2]` from `A[1, 0]`. Every other row reads a field through the module's and the fixture's reading of the declaration; this one reads it through E205's, so a module and fixture that misread the field order alike, green at G1 to G7, put the byte elsewhere here, at byte 64 under a `5x + y` reading |
| G3 | `ks-out` at 0 for 200 of G1's state | the bytes equal `:865` |
| G4 | zero state, `ks-xor-in` of `:865` at `(pos, src-off, len)` for (0, 0, 0), (0, 0, 1), (0, 0, 7), (0, 0, 9), (3, 3, 5), (5, 5, 13), (135, 135, 1), (136, 136, 64), (168, 0, 24), (192, 192, 4), (199, 199, 1) | the lanes equal those of `:865`'s span placed at `pos`, zeros elsewhere |
| G5 | a state from `:868-872`, `ks-xor-in` of `:865` at (0, 0, 200); and at (3, 3, 5) | every lane 0; bytes 3 to 7 zero and every other byte `:865`'s |
| G6 | zero state, `ks-xor-byte` of `:865`'s byte `p` at `p` for 0, 7, 8, 135, 167, 192, 193, 194, 195, 199 | the lanes zero but byte `p` |
| G6p | the pad law: `0x1F` then `0x80` at 135 (FIPS202:37) | byte 135 is `0x9F`, every other byte 0 |
| G6m | the low byte: `ks-xor-byte` of `0x1FF` at 0 | byte 0 is `0xFF`, byte 1 is 0 |
| G7 | a state from `:868-872`, `ks-out-xor` against `:1666` at (0, 0, 200), (0, 0, 13), (3, 3, 5), (168, 0, 24) | `:865` XOR `:1666` over each span; the returned state's lanes unchanged |
| G8s | the state range, a run each, any source of 200 bytes at `src-off` 0: in `ks-xor-in`, `ks-out` and `ks-out-xor`, `(pos, len)` (193, 8), (−1, 8), (0, −1); in `ks-xor-byte`, `pos` 200 and −1. Eleven rows | `E176`'s class status and line, naming `range-guard` and `end`, `pos`, `len`, `end`, `pos` in that order; `before <row>` printed and `after <row>` not |
| G8r | the source range, a run each, in `ks-xor-in` and `ks-out-xor`: (0, −1, 8) over 200 bytes; (0, 0, 8) over 7; (3, 0, 5) over 4. Six rows | as G8s, naming `pos`, `end`, `end` |
| G8i | in range, in mode `all`: `ks-xor-in`, `ks-out` and `ks-out-xor` at (192, 192, 8) over 200, `pos + len` 200; `ks-xor-in` and `ks-out-xor` at (0, 0, 8) over 8 and (3, 0, 5) over 5; all three at `pos` 200, `len` 0; `ks-xor-byte` at 199 is G6's | the lanes or bytes of the span; at `len` 0 the state unchanged and the bytes empty |
| G9 | `heap-allocated` (`lib/ports/process.port:36`) read around N and 2N calls, N = 100: of `ks-xor-in` over a 192-byte block at (0, 0, 192), of `ks-xor-byte`, and of bare `keccak-st` constructions | A-XI and A-XB: each absorb's delta per call equals A-ST's, one construction's, 208 B by form (§2). Recorded with no bar: A-ST itself, and the deltas per call of `ks-out` and `ks-out-xor` over 8, 16, 136, 168 and 200 bytes, each a construction (§2) beside its output |

The G8 status and line are whatever `E176`'s SPEC fixes for the class (`decision-bounds-trap-form.md:106-111`). That SPEC is not yet written, so the judge's expected text for those rows is not written here: it is written from that SPEC at build, which is part of `E252`'s wait, and no row guesses it.

A-ST is known in form before build: a construction is one arena cell of `8(1 + fields)` bytes (`lib/lowering/x64/mach.chiral:517`), so a `KeccakSt` is 208 B, as the audit's probe read on a 25-field record (§6), and `docs/benchmarks/crypto-kernel-allocation.md:72` reads ChaCha's 16-word state at 136 B by the same form. A-XI and A-XB pass at 208 B per call. Requirement 5's zero for a construction is the backend's to reach, by `emitted-speed/X1` to `X3` under `crypto-primitives/K20`'s law (⚑ 2026-10-15, E244 SPEC §8: this read "by unboxing under `crypto-primitives/K20`"; K20 holds the law and gate, `K20.md:206`), unminted, and no row here sets it. A red A-XI or A-XB at first build with no mutant applied is an allocation beside the construction: a `Bytes` in the absorb is this element's, a `Bits 64` value that allocates is `E247`'s.

**Mutants**, each the fixture over a scratch `lib/` with one edit to `lib/crypto/keccak-state.chiral`, run in every mode, its red set pinned whole at build; the rows named are the ones that must be among it. A mutant whose red set is empty reads red as a survivor (`prog/gate-shamir.chiral:649`).

| mutant | step | the edit | red at |
|---|---|---|---|
| M-5XY-OUT | 1 | `ks-lane-bytes`'s base read as `(ks-ix y x)` | G2 at byte 8 |
| M-SBE | 1 | `ks-lane-bytes`'s `store-le` made `store-be` | G2 at byte 0 |
| M-5XY-BOTH | 1 | `ks-ix` made `(+ (* 5 x) y)` | G2, G2π at byte 64, G6 at `p` 8; G1 at step 2; green at G3, why the gate never reads the round trip alone |
| M-BREV | 1 | `ks-byte-in`'s arm 0 shift 0 made 56 | G6 at 0, 8, 192; G6m; G2π |
| M-BX | 1 | `ks-byte-in`'s `(bxor lane w)` made `w` | G6p |
| M-BMASK | 1 | `(bandi b 255)` made `b` | G6m |
| M-NOGUARD-O | 1 | `ks-out`'s guard removed, `len` passed on | G8s `ks-out` (193, 8), (−1, 8), (0, −1) |
| M-NOGUARD-XB | 1 | `ks-xor-byte`'s guard result made `1` | G8s `ks-xor-byte` 200 and −1 |
| M-SWAP | 1 | `ks-out`'s guard given `len` for `pos` | G8s `ks-out` (−1, 8) and (0, −1), the line naming the other bound |
| M-LIM | 1 | `KS-BYTES` made 201 | G8s every `pos + len` 201 row and `ks-xor-byte`'s 200 |
| M-5XY | 2 | `ks-lane-in`'s base read as `(ks-ix y x)` | G1 at lane 1, `FF97A42D7F8E6FD4` for `84D5CCF933C0478A`; lanes 0, 6, 12, 18, 24 green |
| M-BE | 2 | `ks-lane-in`'s `load-le` made `load-be` | G1 at lane 0, `E7DDE140798F25F1` for `F1258F7940E1DDE7` |
| M-TAIL | 2 | the tail arm made `lane` | G4 (0, 0, 7), (0, 0, 9) |
| M-HEAD | 2 | the head arm made `lane` | G4 (3, 3, 5), (5, 5, 13) |
| M-JSHIFT | 2 | `ks-fold`'s arm 0 shift 0 made 8 | G4 (0, 0, 1) |
| M-OFF | 2 | the whole-lane load's offset `so` made `pos` | G4 (168, 0, 24) |
| M-NOX | 2 | the whole arm's `bxor lane` dropped | G5's first row |
| M-CLOBBER | 2 | the head arm's `bxor lane` dropped | G5's second row |
| M-OXN | 2 | `ks-lane-ox` passes `lane` for `(ks-lane-in …)` | each G7 row |
| M-OXOFF | 2 | `ks-lane-ox`'s call passes `pos` for `so` | G7 (168, 0, 24) |
| M-NOGUARD-XI | 2 | `ks-xor-in`'s state guard removed, `len` passed on | G8s `ks-xor-in` (193, 8), (−1, 8); green at (0, −1), where the source guard ends naming `len` (§2) |
| M-NOGUARD-OX | 2 | the same in `ks-out-xor` | G8s `ks-out-xor` (193, 8), (−1, 8); green at (0, −1) |
| M-NOSRC-XI | 2 | `ks-xor-in`'s source guard removed, `nxi` passed on | G8r `ks-xor-in`, all three: (0, −1, 8) and (0, 0, 8) end naming `load-le 64`, (3, 0, 5) completes by an unguarded `bget` |
| M-NOSRC-OX | 2 | the same in `ks-out-xor` | G8r `ks-out-xor`, all three |
| M-SRCPOS | 2 | `ks-xor-in`'s source guard given `pos` for `src-off` | G8r `ks-xor-in` (0, −1, 8), `E250`'s load naming `load-le 64`; green at the short sources |
| M-BCAT | 2 | `ks-xor-in`'s end computed through `(blen (bcat src KS-EMPTY))` at zero net value | A-XI alone |

M-DROP is not run: it is equivalent on the tracked compiler (§2), and `E252`'s G7 shows the guard surviving the shipping optimizer read or unread (`K74.md` §6, the gate's G7, with M-DCE). A mutant per compare inside the guard is `E252`'s gate. G2π has no mutant of its own: the defect it alone sees is the module and the fixture misreading the declaration alike, which no one edit of `lib/crypto/keccak-state.chiral` makes; M-5XY-BOTH and M-BREV are red there.

- **Baseline:** no phase 52; no `crypto/keccak-state` module, no `ks-` def outside E249's specced `KStep`, no `KeccakSt`.
- **Expected:** phase 52 green at each step: step 1 with P1, J1, I1, X1, X2, G2, G2π, G6, G6p, G6m, G8's `ks-out` and `ks-xor-byte` rows, A-XB and its ten mutants red; step 2 with every row and all 26 mutants red. Phases 38, 50 and 51 read as before.
- **Named phase:** 52, `run_phase 52 "the Keccak state map (E251)"   keccak-state.sh`. Phases 46 to 51 are claimed (46 E243, 47 E245, 48 E244, 49 E247, 50 E248, 51 E250), E249 has none, and 52 is free in `tools/test/run-tests.sh` and in every SPEC (grep, 2026-10-15). K16's one-gate rule binds a gate over E205's module (E205 SPEC:134); this gate's mutants edit `lib/crypto/keccak-state.chiral` alone and its fixture imports `crypto/keccak-p` as `E206`'s and `E244`'s will, so its rows stay out of phase 38 (`K73.md` §7, check 3).
- **Cost:** 27 fixture builds and about 18 runs of each, about 490 child runs, unmeasured; the step records the phase's wall time and sets no bar.
- **Done when:** `tools/test/run-tests.sh` prints phase 52 green with every row above passing and every mutant in the table red at its named rows, its red set pinned.

## 5. Residue and links

- **Deliberately unbuilt:** the guard (`E252`, from `crypto-primitives/K74`); a construction's zero allocation (`crypto-primitives/K20`, §4); the class's routine and line (`E176`); M-DROP, until `E17` wires `dead`, a `revisit` trigger here and on `E252`'s G7, whose M-DCE is that trigger made a mutant; the refinement that sheds the guard (`enforcement/N18` to `N22`); the secrecy of positions and loaded bytes (`K68`, `KL1`); `St`'s constructor under `N54` (`enforcement/N54`, decision 3a); a second representation's map (`K14`, `K51`).
- **Owed elsewhere, none written by this run:**
  - **The design** (`docs/arcs/parts/crypto-primitives-K73.md`): decision 8 (`:189`) and the named limits (`:196`) read whether a `KeccakSt` construction allocates as unmeasured until E205's R5p. It allocates 208 B by form (§4, §6), so the six per Keyak block are 1,248 B beside the permutation's, and the Crypt read's `KsOut` 24 B more; the zero is `crypto-primitives/K20`'s. G2π is a row the design's gate did not name. The rest this list held, the rename, the low byte, a construction per read, four compares, M-DROP, and M-BREV and M-JSHIFT as one-arm edits, landed at `c9b40457`. ⚑ *2026-10-15, SPEC audit: this bullet listed those as owed.*
  - **`E206` SPEC** `:74`, `:143`: the byte layer's load and read move to `ks-xor-in`, `ks-xor-byte` and `ks-out`; `finish` writes `0x1F` and `0x80` by `ks-xor-byte`; the module imports `crypto/keccak-state`; the state is `KeccakSt`.
  - **`E244` SPEC** `:59`, `:146`: the core imports `crypto/keccak-state`, waits on `E251` in place of `K67`'s lane load, and spells the state `KeccakSt`; Crypt is `ks-out-xor` then `ks-xor-in` of the output on unwrap or the input on wrap, Inject `ks-xor-in` from 0 or Rs, the frame bytes `ks-xor-byte` at Ra to Ra+3, the tag `ks-out`. R5a gains a sub-row R5a-map beside R5p (`:135-140`), reading this element's share from G9's A-XI and A-XB and the read's construction, so a red R5a names its owner. R5a's closing sentence (`:140-143`) reads a red R5a as on E205's account alone; at first build it is red on two, E205's permutation and this element's six constructions and one `KsOut` a block, about 1,272 B a block carrying plaintext (⚑ 2026-10-15, CP-64: this read "a block of a metadata-only wrap"; R5a's metadata-only block makes three constructions, 624 B), so the sentence names both and keeps the expectation at 0.
  - **`K67`'s design and `E250`'s SPEC:** the many-word store limit (`K67.md:209-212`; `E250` SPEC:43, a non-goal) now has its row, this one.
  - **`E252`:** if its SPEC moves the spelling `range-guard`, this SPEC's spelling follows by a doc edit.
  - **Research, one `FD` row:** decision 9, with HXXKCP:153's byte type (§2, prior art).
  - **No lens row for the `ks-` prefix.** It leads two families, E249's `KStep` constructors in `lib/evidence/` and this map in `lib/crypto/`, and no name collides (§2). No lens's test fits it: nothing is wrong, nothing is wanted, and no claim is bounded (`records/lenses/README.md:15-20`). ⚑ *2026-10-15, SPEC audit: this read "A lens note, for whoever holds `records/lenses/`".*
- **Follow-on:** `E206` step 1 and `E244` step 1, the consumers; `E252`, the guard.
- **Related:** [[arcs/parts/crypto-primitives-K73]], [[arcs/parts/crypto-primitives-K74]], [[decisions/decision-state-map-range-guard]], [[decisions/decision-bounds-trap-form]], [[elements/specs/E205-keccak-p-1600-nr-five-SPEC]], [[elements/specs/E250-byte-order-at-every-load-SPEC]], [[elements/specs/E248-pin-reader-sha-256-that-SPEC]], [[elements/specs/E249-keccak-p-1600-inverse-steps-SPEC]], [[arcs/crypto-primitives-arc]].

Every `E#` named here is minted: E17, E176, E205, E206, E208, E244, E245, E247, E248, E249, E250, E252. Every roster row named exists: `crypto-primitives/K14`, `K16`, `K20`, `K51`, `K67`, `K68`, `K72`, `K73`, `K74`, `KL1`, `enforcement/N18` to `N22`, `N53`, `N54`.

## 6. SPEC audit, 2026-10-15

`pipeline-audit` at SPEC level over both steps. Bundle:
`python3 tools/pack/pack.py E251 --audit spec`. Re-read at `e8ff9a84`, after
the doc sweep `c9b40457` and `E252`'s mint. Six probes ran on the tracked
`bin/chirality-bin` through `judge_build`, in a scratch directory outside the
tree. **Verdict: step 1 PASS, step 2 PASS.** No FLAG. Every fix is in place,
and no line this file's citers read moved (`K73.md` cites `:30`, `:34`, `:37`,
`:38`; every new line sits below them).

**The rebuild per read, re-probed.** A def `(-> (1 s Tq) Rq)` that cases `s`
and returns it in a quantity-1 field is refused `load: linear binder usage
mismatch`; the same def returning `(tq a b)` rebuilt builds and exits 42; one
returning `s` uncased exits 42. Two more: a quantity-ω `peek` applied to the
quantity-1 `s` and `s` then returned is refused the same way, and the surface
holds no as-pattern or borrow (`lib/surface/parse.chiral`, grep). So
rebuilding from the case's binders is the one form at quantity 1. A state
cased under two unannotated `let`s binding `I64` guard results builds and
returns the right value (exit 39), so E206's P3 refusal under a `let`
(`E206` SPEC:70) reaches the linear binder as the bound expression, not this
form. **Its price:** a 25-field record rebuilt through a quantity-1 def moved
`heap-allocated` by 208 B, `8(1 + 25)`, the form at
`lib/lowering/x64/mach.chiral:517`. So a `KeccakSt` construction allocates,
the six per Keyak block are 1,248 B, and the Crypt read's `KsOut` adds 24 B.
`E244`'s R5a is red at first build on two accounts, E205's permutation and
this element's, and its own text already keeps the expectation at 0 and
reports the shares; §5 owes it the second account. The zero is
`crypto-primitives/K20`'s, unminted, the backend's unboxing, which
`docs/benchmarks/crypto-kernel-allocation.md` §1 found absent in ChaCha's
kernel. G9's bar, A-XI and A-XB at A-ST, is relative and stands; §4's owner
sentence read a construction's allocation as reddening A-XI, which it cannot,
and is fixed.

**The low byte.** `bput-u8`'s comment is the tree's convention
(`lib/lowering/tal/bytes.chiral:603-610`, *"the single byte is that low
byte"*), and `cc-b1` and `pm-b1` take the low byte by `bslice` of
`pack-u32` (`chacha.chiral:160`, `prim.chiral:36`). Regularity
(`docs/definitions/design-principles.md:22-26`) reads for the mask: the one-byte
writers that look alike behave alike. P4 is a default-path rule, rows P4.a to
P4.e (`docs/definitions/bug-classes.md:324-328`), and does not reach a value's
range. The bounds class covers access paths and a byte value is no access.
The type cannot carry it: `bits-widths` admits 64, then 32 (E245 SPEC:155),
no 8. No correct consumer passes 256 or more: the pads are constants and
Keyak's frame bytes are `enc8` of offsets below Ra, KEYAKV2:378
*"Rs ≤ R a ≤ b−832 < 248"*. The mask holds; refusing is no FLAG.

**The 26 mutants.** Each edit's needle was checked for one matching line under
`edit`'s rule (`tools/test/pin.sh:48-57`, `grep -cF`) against §3's layout. One
fix: the head and tail arms of `ks-lane-in` carry one expression, so each now
sits on one line with its guard (§2 (iv), step 2). Each red set was traced on
the eight-arm fold. The named rows are each red. Beyond them, pinned whole at
build: M-BREV at G6m and G2π; M-5XY-BOTH at G6 135 and 167 and G6p;
M-TAIL at G4 (0, 0, 1), (192, 192, 4) and G7 (0, 0, 13); M-JSHIFT the same
tail rows; M-HEAD at G4 (135, 135, 1), (199, 199, 1), G5's second row, G7
(3, 3, 5) and G8i's (3, 0, 5); M-SWAP at G2 and G3, where the swapped guard
returns 0; M-SRCPOS at G8i's `ks-xor-in` (3, 0, 5) over 5, which ends mode
`all`. **M-BREV**, arm 0's shift 56: red at `p` 0, 8 and 192, the G6 values
with `p mod 8 = 0`, each of `:865`'s bytes there nonzero (`E7`, `8A`, `49`).
**M-JSHIFT**, the fold's arm 0 shift 8: arm 0 is in range only in a tail arm,
since a head lane's byte `base` lies below `pos`; red at (0, 0, 1). M-5XY's
lane-1 value and M-BE's reversal hold against KECCAKIV1600:868. G8s and G8r
expected bounds follow `K74.md` decision 4's compare order: `end`, `pos`,
`len`, `end`, `pos`; `pos`, `end`, `end`.

**A gap in the gate, fixed.** Every row read a field through the module's and
the fixture's reading of `KeccakSt`'s declaration, both written by one hand
against one landed order, so a shared misreading stayed green at G1 to G7. G2π
reads one field through E205's `pi` (step 2, already waited on), against
FIPS202:23's matrix, and needs no pin. It has no mutant of its own (§4).

**G8.** `E176`'s SPEC is not written (no file under `docs/elements/specs/`).
The expected line and status are stated as a wait and not written, now in
words.

**Pins and records.** The fixture reads KECCAKIV1600 by a baked path through
`pin-lines`, `pin-state` and `pin-word64` with no digest check; P1 checks the
digest by `pin-open` in the judge, and I1 compares every input the fixture
echoes, `:865`, its lanes from `:868-872` and `:1666`, with the judge's
verified reads, so each fixture input is tied to the checked bytes. Records go
through `gj-write-path`, about 22 KB re-counted from §4's rows, and stdout
carries `recs-file`, the G8 markers and `end` (PRB-118). The mode file now sits
in the judge's `scratch` directory, where `gj-write-path` writes
(`gate-judge.chiral:372-373`). The pin path under `.planning/sources/` is the
path `pin.sh:43` reads, as E248's and E250's SPECs cite it, not an authority.

**Phase 52.** Free in `tools/test/run-tests.sh` and in every SPEC. The phase 50
line is `:401` at `e8ff9a84` and `:402` in the working tree beside another
lane's uncommitted phase 46; the citation now names the line by content.

**The `ks-` prefix.** No collision: E249's five constructors are taken by
nothing here, and `ks-o` against `ks-out` is a constructor beside a def. No
lens test fits a shared prefix, so §5 owes none.

**Citations.** Every cite into `K73.md` sat 12 lines low, against the design
at `696a72ef`, where the SPEC was drafted, and `c9b40457` kept its line
count; the twenty are re-pointed. `K74`'s design lines and section names were
checked against `bdf63e67` (G7 is in its §6, fixed). E205 SPEC `:66`, `:71`,
`:124`, `:134`, `:162`, `:165-174`, `:210`; E250 SPEC `:18-24`, `:43`, `:58`,
`:159-170`, `:188-189`; E245 SPEC `:160`, `:214`; E244 SPEC `:59`, `:119`,
`:135-143`, `:146`; E206 SPEC `:70`, `:74`, `:143`; E248 SPEC `:138`,
`:211-221`; E249 SPEC `:56`, `:63-64`; `optimize.chiral:76`, `:82-93`, `:170`;
`compile-back.chiral:222`, `:243-247`; `gate-judge.chiral:87`, `:135-137`,
`:374-375`; `pin.sh:49-57`, `:61`, `:69-70`, `:82-96`; `gate-judge.sh:45-54`;
`bytes.chiral:150-159`, `:605-610`; `prelude.chiral:98`; `lower.chiral:158-161`;
`loader.chiral:207-212`; `chirality-resolve.sh:80-82`; `pin-text.chiral:278-280`;
`problems.md:1658-1668`; `findings.md:4473`, `:4508`;
`decision-bounds-trap-form.md:106-111`; `K67.md:209-212`; `K72.md:73`;
`gate-shamir.chiral:649`; `process.port:36`; HXXKCP:153; the KECCAKIV1600
digest, recomputed: each carries what the SPEC says.

**Prior art.** XKCP's `AddByte` types its byte `unsigned char` (HXXKCP:153,
FD-76's pin), so a wider value is narrowed at the call. No search ran for a
published state map that rebuilds a linear state per read; the probe settles
the form in this tree, and the cost question is `K20`'s. The FD row decision 9
owes stays owed.
