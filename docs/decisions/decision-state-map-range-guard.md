---
node: decision-state-map-range-guard
layer: decision
related: [records/author-calls, records/findings, arcs/crypto-primitives-arc, arcs/diagnostics-arc, crypto-primitives-K73, crypto-primitives-K67, diagnostics-L5, decision-bounds-trap-form, design-principles, decision-primitive-with-consumer]
status: settled
updated: 2026-10-14
---

# Decision: a Keccak state-map call outside its ranges ends through the bounds class's fail routine, by a range guard at the call's entry

Derived 2026-10-14 under `.planning/protocol/reconcile.md`, verdict `DISSOLVED`,
for `records/author-calls.md:742`. The adversarial check ran 2026-10-14 and
held, with corrections applied; the author keeps a veto.

## 0. The fork

`crypto-primitives/K73`'s four defs take a byte position and a length into a
25-lane state, and `ks-xor-in` and `ks-out-xor` also a source offset into a
source (`docs/arcs/parts/crypto-primitives-K73.md:124-135`, Shape B). The lanes
are named fields, so no access leaves the state. The question is what a call
does when it asks past byte 200, before byte 0, for a negative length, or past
its source's end (`K73.md:186`, decision 5).

| | option |
|---|---|
| (a) | a pure guard operation checks the call's ranges and ends through the bounds class's one fail routine, the ending `docs/decisions/decision-bounds-trap-form.md` settles for a `Bits` load |
| (a') | (a) with a general guard: any `Bool`, ending through that routine |
| (b) | each def returns a sum with a refusal arm |
| (c) | XKCP's caller contract, an assert in a debug build alone (HXXKCP:167-170); in this tree the call returns short or drops bytes, and reports nothing |
| (d) | positions and lengths refined by type, an out-of-range call refused at compile time |
| (e) | the def makes a dummy access that traps for it: a `bslice` or a `load-le 64` of a constant 200-byte cell at the requested range |
| (f) | Go's reporting clamp: the def absorbs or reads what fits and returns the count beside its result, as `subtle.XORBytes` returns its `n` (GOSUBTLEXOR:9-10) |
| (g) | the defs typed `=>`, ending by `halt` with a message |
| (h) | a pure extern that only fails, the range compares written in `K73`'s defs |

The row listed (a) to (d). (a'), (e) and (f) are added here, and (g) and (h) by
the adversarial check. Each is a complete
answer, so none is refused as an improper split. The row's reason that (a)
would also guard the partial lane's `bget` reads before `diagnostics/L7` would
be such a split if it grounded anything, and §4 takes it as no ground.

## 1. The ground

- **The call has two halves, and they sit differently against the class
  ruling.** `records/author-calls.md:96`'s ruling words are *"(c) Two
  properties"*, and their subject is the bounds class. The row's ⚑ of the
  same day records a second remark of the author's, on how the bounds row
  reads once a gated trap ships, and it does not reach the map. The row around them
  reads the first property, *no access leaves its buffer*, as ENFORCED once
  every access path traps. That phrase is the row's text, and `K73.md:202` and
  `records/author-calls.md:742`'s text before this run set it in italics as
  if it were the author's.
  - **The source half is in the class on the ruling's own predicate.** A
    source range past its end is read by `K67`'s `load-le 64` at a whole lane
    and by `bget` at a partial one (`K73.md:129-132`). Both are access paths.
    `decision-bounds-trap-form.md` settles the load's ending, and
    `diagnostics/L7`'s design takes the same answer for `bget` (`:164-165`).
  - **The state half makes no access past a buffer.** `KeccakSt` has no lane 25
    (`K73.md:186`), so `:96`'s predicate is not met, and this note does not
    stretch the ruling to it. `:97`'s words are *"E: trap"* and its subject is
    `nb-bslice-t`, the row's title, so it does not reach the map either.
- **Regularity** (`docs/definitions/design-principles.md:22-23`): things that
  look the same behave the same, and things that behave differently look
  different. `(ks-out st 190 20)` and `(bslice bs 190 210)` over a 200-byte `bs`
  look alike: a byte sequence of fixed length, a position, a length, bytes
  back. `nb-bslice` as `L5` designs it tests the request before it copies a
  byte, and a failing test ends the process (`docs/arcs/parts/diagnostics-L5.md:743-747`).
  That is `:97`'s settled behaviour at that site, used here as the comparand
  and stretched to no other. So the state half is the event `nb-bslice`'s
  trap answers, a request for bytes the sequence does not hold, and regularity
  asks one behaviour of both whichever class the state half is filed under.
  `decision-bounds-trap-form.md:94-95` applied the same test to the load.
  The representation does not move the event. Under `K51`'s byte-wide state
  the map is the identity over 200 bytes in place (`K73.md:192`, decision 11),
  and there `(ks-out st 190 20)` is a slice past a 200-byte buffer, inside
  `:96`'s predicate; XKCP's byte state is overrun by it (HXXKCP:172). One
  call is not two events by the representation behind it, so the guard's
  ending names a bound and (a')'s defect does not arise.
- **P1** (`PRINCIPLES.md:27-28`): a substrate whose every action *"is named
  and therefore gateable"*.
- **P4** (`PRINCIPLES.md:125-128`): the well-behaved shape is the
  low-ceremony default. Its limit (`:138-142`): where a check cannot see
  safety, the tax lands on safe code.
- **Requirement 5** (`docs/arcs/crypto-primitives-arc.md:139-140`): no
  allocation in an inner loop, which `E244`'s R5a measures per block
  (`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:135-140`).
- **Sources.** FD-40 (`records/findings.md:632`): a clamp that reports nothing
  is the one shape no surveyed system defends. FD-63 (`:1995`): a static proof
  adds that the check never fires. FD-137 (`:4473`): Go and Rust end a bounds
  failure by an out-of-line routine. The state-byte interfaces of XKCP,
  HACL\*, Jasmin, libkeccak and Go are read in FD-139
  (`records/findings.md:4508`), from the five pins this run added and three
  held before.

P2, P3 and P5 do not separate the options. Each run-time ending goes through
the substrate's exit, as `bslice`'s and the load's do
(`decision-bounds-trap-form.md:70-71`), no option adds a crossing or a graded
cost, and none is a region past proof.

## 2. Measured, 2026-10-14 at `d43a2255`, by reading

| what | measured | where |
|---|---|---|
| a pure def that ends the process | none; the halting externs `exit` and `halt` are `=>` | `lib/ports/process.port:13-14`; `K73.md:54` |
| how a pure prim enters | a prelude `extern` with a `->` type, as `bget` and `bslice` | `lib/prelude/prelude.chiral:97-98` |
| how one lowers | `bslice` to a call into `native-lib` through `prim2lib-table`; `bget` to an inline `n-bget` | `lib/lowering/tal/erase.chiral:115`, `:163-165` |
| `E245`'s kernel table | the one place a `Bits` name is declared | `K67.md:189`, decision 1 |
| an unused prim | dropped by `dead` alone: `droppable?` drops an `i-prim` whose destination nothing reads, and the shipping path runs `fold` alone, so an unread prim runs (`K74.md` §2, probes P1 and P2; PRB-122) ⚑ *2026-10-15: this read "dropped" with no pass named* | `lib/lowering/upper/optimize.chiral:170`; `lib/lowering/compile-back.chiral:222-230`, `:243-247` |
| a fielded constructor | a fresh cell per construction, `ti-cona`; any fielded constructor boxes its type | `lib/lowering/tal/ir.chiral:23`; `erase.chiral:6` |
| the pure library at emit | `E204` refuses emit when a `native-lib` routine holds a `ti-sys` or calls a routine outside `native-lib`, or a `prim2lib-table` target is outside it. Its own red mutant E1 is `nb-id` calling `nb-arena-fail`. Built at `491936ed`, 2026-09-30 | `lib/lowering/compile-emit.chiral:292-297`, `:310-315`, `:350-351`; `docs/elements/specs/E204-extern-honesty-pure-declared-extern-SPEC.md:245` |
| `L5`'s reach to a fail | measured *"Constructible today"* on 2026-09-10 (`897c01c1`): `nb-bslice` calls `nb-arena-fail` or `wrap-halt` by name | `diagnostics-L5.md:333-339` |
| a build mode | none: no `DEBUG`, `NDEBUG` or build switch under `lib`, `bin` or `tools/test/run-tests.sh` (`grep -rln`) | |
| the checker's bounds | constants alone, no bound carried through `+` | `lib/crypto/keccak-p.chiral:56-58` |
| map calls per Keyak block | two absorbs and three single bytes, beside the reads | `K73.md:194-195` |
| the consumers' call sites, by `K73`'s owed mapping | thirteen. Six carry constants alone: `E206`'s block absorb at 0 for 136 and its `0x80` at 135; `E244`'s four frame bytes at 192 to 195. Seven carry a computed length or position: `E206`'s tail absorb and squeeze, for a data length, and its `0x1F` at the tail's end; `E244`'s Crypt read and absorb for ωC, its Inject from ωI, 0 or Rs, and its tag for τ/8 B, a session value. Added by the adversarial check at `367bfd86` | `K73.md:66-67`, `:304-312`; `E206` SPEC:137-142; `E244` SPEC:113-128; KEYAKV2:383-405 |

So (a) costs four signed compares and untaken branches per range, at most two
ranges per call, beside a 25-field `KeccakSt` construction per absorb. Its time is
unmeasured. ⚑ *2026-10-15, `K74.md` §3 and decision 5: this read "three signed compares"; over `I64` the subtraction wraps without a fourth, `pos ≤ lim`, ahead of it.*

## 3. Eliminations

| option | removed by |
|---|---|
| (b) | **Regularity.** A request past a byte sequence traps at `bslice` and at the load, and would answer here as a value: one event, two endings. **P4.** Every correct call site cases an arm it never takes (`PRINCIPLES.md:125-128`), the tax on safe code `:138-142` names. The arm has no handler: `E206` and `E244` are `(cat A)` modules with no trap of their own (`K73.md:54`), so each would carry it into its own result, beside `E244`'s refusals of a key or nonce length (`E244` SPEC:120-121), which answer a caller's input where this arm answers a defect. **Precedent.** FD-40 §3 (`records/findings.md:640`): Swift classes an out-of-bounds access as a logic failure, SWIFTERRRAT:266 "handled by fixing the code, not by attempting to recover dynamically." Rust ships the total form beside the panicking index under another name, RUSTSTRIDX:369 "    fn get(self, slice: &str) -> Option<&str> {" (`:638`), so a refusal form enters only as a second entry a consumer asks for, and neither consumer asks: each bounds its ranges by its rate (`K73.md:66-70`). **Measured.** The wrapper is a fresh cell per call (`ir.chiral:23`), the map's own share at R5a beside `E205`'s `KeccakSt` at R5p (`E244` SPEC:135-140), as `K67`'s Shape B fell on a `Maybe` per lane (`K67.md:150-152`). **For the state half alone** (adversarial check), beside a trap for the source half, one def's out-of-range calls end two ways by which range failed, and the arm and the wrapper stay |
| (c) | **P1.** A short result or a dropped byte names nothing. `ks-xor-byte` at 200 is a no-op, so a frame byte at Ra+3 (KEYAKV2:383) placed one too far, or the pad's `0x80` (FIPS202:37), vanishes, and the state differs with no signal before a tag fails at interop. **FD-40** (`:632`): a clamp that reports nothing is the shape no surveyed system defends. **Regularity.** `nb-bslice` traps the same-looking request (§1). **Precedent that does not transfer.** XKCP's assert runs under `#if DEBUG` alone (HXXKCP:167-170, in `KeccakP1600_AddBytes`), and its loop writes HXXKCP:172 "        state->A[offset+i] ^= data[i];" with no bound, so its release build overruns the state's memory. It rests on a trusted caller and a build without checks, and this tree has no build mode (§2). libkeccak states its contract the same way, LIBKECCAKH:167 " *                 (undefined behaviour otherwise)". The lane form turns XKCP's overrun into a silent clamp, which is (c) |
| (d) | **The other question.** (d) answers whether a reachable call traps; this call asks what a call outside its range does when it runs. FD-63 (`:1995`) finds that a static proof adds that the check never fires and leaves the dynamic semantics as they were, and `decision-bounds-trap-form.md:97` took the compile-time refusal out of the load's fork on `:96`'s cell J. By regularity the map takes the class's two halves: the run-time ending now, and a refinement that lets a proven call shed the guard, owed with the class's cell J (`enforcement/N18` to `N22`). **Measured, deciding nothing.** The checker carries no bound through `+` (`keccak-p.chiral:56-58`) and both consumers compute their lengths, so (d) alone refuses every consumer call today; that precondition is queued with cell J. **Precedent.** HACL\* refines the rate and fixes the input's length, HACLSPECSHA3:96 "  (rateInBytes:size_nat{rateInBytes <= 200})" and HACLSPECSHA3:97 "  (input:lbytes rateInBytes)", at position 0 with no offset. Jasmin indexes the state at run time, JADEKECCAKREF:69 "    state[:u8 i] ^= c;", states the precondition as a comment, JADEKECCAKREF:44 "// obs: @pre: inlen < rate_in_bytes", and proves array accesses in bounds (JASMINSAFETY:13), leaving a safety precondition on the export function's caller (JASMINSAFETY:20). Both are cell J's precedents over a prover this tree lacks, and neither says how a run-time request outside its range ends. **For the state half alone** (adversarial check): the bound is on `pos + len`, and seven of the thirteen consumer sites carry a computed length or position (§2), so a static refusal refuses them today; the six constant sites are where cell J's refinement sheds the guard |
| (a') | **Regularity, the second half.** Any `Bool` would end under the class's line and status, so a failure that is no bound's looks like a bounds failure: two events, one ending, as `decision-bounds-trap-form.md:95` found for code −22. **P1.** A `Bool` carries no bound, so the line cannot name the bound that failed (`diagnostics-L5.md:757-759`). (a)'s guard ends only for a range its own arguments state |
| (e) | **Regularity, applied to the code.** A load or slice whose result is discarded looks like an access and behaves as a check, and the class's line then names `bslice` or `load-le 64` for a call that asked for neither (P1). **Measured.** `bslice` copies its range into a fresh cell, an allocation per call at R5a, and an unused one would be dropped by `optimize.chiral:170`'s rule unless the def threads its result, a rule of `dead` alone, which the shipping path leaves unwired (`compile-back.chiral:222-230`, `:243-247`; PRB-122) ⚑ *2026-10-15: this read "an unused one is dropped"; the elimination stands on its other grounds*. **Measured by the adversarial check.** A load checks one word, `[off, off + 8)` at 64 and `[off, off + 4)` at 32, the admitted widths (`K67.md:190`, decision 2), so a dummy load at `pos` answers another predicate: it refuses Keyak's frame bytes at 193 to 195, written every block (KEYAKV2:383), and passes a negative `len`, a wrong check and not only a misnamed one. A dummy `bslice` states the range exactly and is not free: it copies `len` bytes per call against decision 8's absorbs that allocate no `Bytes` (`K73.md:189`), lowers into `native-lib` and meets `E204` (§5), and traps only after `diagnostics/L6`'s audit, which gates the trap commit (`diagnostics-L5.md:788`), a wait (a) does not take |
| (f) | **P4.** The shortfall shows only if the count is read, so the cheapest call, the one that ignores it, is the unsafe one (`PRINCIPLES.md:125-128`). **Regularity**, as (b). **Measured.** A count beside `KeccakSt` is a record per absorb, R5a. **Precedent.** Go uses the count to step through its input and keeps the state range on a slice expression, HXGOSHA3W:107 "		x := subtle.XORBytes(d.a[d.n:d.rate], d.a[d.n:d.rate], p)", which panics out of range (GOSPEC:8471-8472, `records/findings.md:638`), and `XORBytes` itself traps a short destination, GOSUBTLEXOR:13 "// XORBytes panics without writing anything to dst." Go's state range traps, which is (a) |
| (g) | **Measured.** The halting externs are `=>` (`lib/ports/process.port:13-14`), so the arrow reaches every caller, and `E206` and `E244` are `(cat A)` modules (`K73.md:54`) that would carry an effect for a defect no correct call reaches. **Regularity.** `halt` is not the class's routine, so the class gains a second ending, as `decision-bounds-trap-form.md:98` found for `wrap-halt` |
| (h) | **Regularity**, as (a') and wider: the operation that ends no longer decides, so any pure def could end under the bounds line for any cause, and the line names no bound its arguments were checked against (`diagnostics-L5.md:757-759`) |

## 4. The surviving option, (a)

- **The guard.** One prim, typed pure over `I64`, taking a limit, a position
  and a length. It returns when `0 ≤ pos`, `0 ≤ len` and `len ≤ lim − pos`,
  checked as four compares, `pos ≤ lim` ahead of the subtraction so it cannot wrap when `lim` is negative (`K74.md` §3, §7), and
  otherwise ends through the class's fail routine, naming itself and the bound
  that failed. It returns a value the def consumes, the length, since an
  unused prim would be dropped by `dead` (`optimize.chiral:170`), a pass the shipping path leaves unwired (`compile-back.chiral:243-247`; PRB-122). ⚑ *2026-10-15, `K74.md` §3, §7 and decision 3: this read "the subtraction taken after the first compare so no sum overflows", which wraps for a negative `lim`, and "since an unused prim is dropped"; the guard is kept read or unread today.* It is a range check and
  nothing wider, so it ends only for a bounds event.
- **Where it is declared.** A prim enters as a prelude `extern`, as `bget` and
  `bslice` do (`prelude.chiral:97-98`). `E245`'s kernel table is the `Bits`
  family's (`K67.md:189`), and an `I64` guard has no place in it. `E247`'s
  refusal of an extern whose type names `Bits 32`
  (`docs/elements/specs/E247-bits-n-familys-lowering-width-SPEC.md:62`) does
  not reach it, and the loader's refusal of a declaration named for a `Bits`
  operation (`docs/decisions/decision-ord-verdict-names.md`) constrains its
  name alone.
- **How it lowers.** One of the two forms the tree holds: a call into
  `native-lib` through `prim2lib-table`, as `bslice` (`erase.chiral:115`), or
  an inline compare and an out-of-line jump, as `bget`'s `n-bget`
  (`:163-165`) and `K67`'s load. The first meets `E204` (§5) as `nb-bslice`
  does; the second does not. `K74`'s design chose the second, inline, which builds
  without waiting on `E176`'s SPEC settling `E204` (`K74.md` §5, decision 2). ⚑ *2026-10-15: this read "The choice is the guard's row's, after `E176`'s SPEC settles `E204`."*
- **Where `K73` calls it.** At each def's entry: the state range against 200
  in all four, `ks-xor-byte` with length 1, and the source range against
  `(blen src)` in `ks-xor-in` and `ks-out-xor`. One request is checked once
  and named once, whatever its alignment. Without the source check, a short
  source ends naming `load-le 64` at a whole lane and `bget` at a partial
  one: one event ending two ways by a detail the caller cannot see. Checking
  the request before reading is `nb-bslice`'s shape (`diagnostics-L5.md:743-747`).
- **What it does not discharge.** It stands in for nothing of
  `diagnostics/L7`. That `K73`'s own partial-lane `bget` reads fall inside a
  checked request is a consequence. `bget` stays unguarded for every other
  caller, `L7` and `:98`'s D (`enforcement/N19`) stay owed, and `:96`'s
  ENFORCED reading still needs both. Taking the guard as `bget`'s cover until
  `L7` lands would be an interim a later piece replaces, which
  `.planning/protocol/reconcile.md` §Proper or not at all refuses. `:98`'s
  subject is the floor's byte instructions against the hand-written TAL
  routines, and it does not reach a library def's check of its own request;
  `K67`'s and `bget`'s traps stay where `:98` and `:741` put them.
- **The observable is the class's.** The line and the status are whatever
  `E176`'s SPEC fixes for the class (`decision-bounds-trap-form.md:106-111`).
  Whether the line names the calling def, by an argument, is that SPEC's, as
  the note leaves it for an inline site (`:153-159`).
- **The precedent.** Go's sponge holds its state as bytes,
  HXGOSHA3W:30 "	a [1600 / 8]byte // main state of the hash", and reaches a
  range of it by a slice expression that panics out of range through the
  runtime's out-of-line routine (FD-137 §1). XKCP's assert is the same check
  in its debug build (HXXKCP:168-169); (a) runs it in the one build this tree
  has.
- **Secrecy.** The guard reads positions and lengths alone, which `K73`
  decision 10 holds public (`K73.md:191`) and `K68` and `KL1` discharge. It
  reads no state or source byte.
- **The wait.** The guard ends through the class's routine, so it builds after
  that routine's own commit, as `K67`'s load does
  (`decision-bounds-trap-form.md:141-149`). `K73` already waits on `K67`'s
  element and through it on that commit (`K73.md:298-300`), so the guard's
  row is the one wait it adds.

## 5. What it leaves open

- **`E204` against the class's routine.** `E204` refuses a `native-lib`
  routine that holds a `ti-sys` or calls outside `native-lib` (§2), and the
  class's routine writes a line and exits. `nb-bslice`'s trap,
  `diagnostics/L8`'s five routines and a guard lowered through
  `prim2lib-table` all reach it from `native-lib`; `K67`'s inline load and an
  inline guard do not. `L5`'s measurement that the call resolves
  (`diagnostics-L5.md:333-339`) predates `E204` by twenty days, and `E204`'s
  mutant E1 is that call. Owed to `E176`'s SPEC, which fixes the routine once
  for the class, and a revisit trigger for `L5`'s design.
  `decision-bounds-trap-form.md` owes the constraint in its own §5, since its
  comparand is `nb-bslice` ending through that routine; the check returned
  the text. `E204` already passes arena growth, which can end by
  `nb-arena-fail`, as substrate (`lib/lowering/compile-emit.chiral:295-297`),
  a ground on which the SPEC can admit the class's routine.
- **The guard's row.** Its name, its lowering, and its gate: each edge in
  range, each of the three bounds ending with the class's line, a mutant per
  compare, and a row showing it survives the optimizer inside a def. It is
  `crypto-primitives/K74`. `records/author-calls.md:95`'s division seats the
  class's routine in `diagnostics` and its judgment and gate in
  `enforcement`; the guard is neither, but a site that ends through the
  routine, as `K67`'s load is. `docs/decisions/decision-primitive-with-consumer.md`
  schedules a primitive with the thing that uses it, `K73` is its one
  consumer, and `K71` sits on that arc on the same ground
  (`docs/arcs/crypto-primitives-arc.md:1398-1400`). The check corrected this
  bullet, which read the division as seating the guard in `diagnostics`.
- **`K73`'s design.** Decision 5 cites this note. G8 (`K73.md:285-290`) reads
  the class's ending at `pos + len` 201, `pos` −1 and `len` −1, and at a short
  source over a whole lane and over a partial one, each named by the guard;
  M-NOGUARD becomes a mutant per range. The mint packet names the guard's row
  under Waits on; `:323-324`'s conditional bullet resolves; `:202`'s
  attribution of *"every access path traps"* to `:96` is corrected. The
  guard's row is `K74`; HXXKCP:166-169 at `:76` and `:202` reads
  167-170; decision 9 cites FD-139.
- **`K67` (`E250`).** Nothing: its load keeps its own guard.
- **Cell J for the map.** A refinement on `pos`, `len` and `src-off` that lets
  a proven call shed the guard, with the class's cell J (`enforcement/N18` to
  `N22`).
- **The sources' row.** FD-139 (`records/findings.md:4508`) reads this run's
  pins and serves `K73` decision 9 in part (`K73.md:190`);
  XKCP's optimized partial-lane path stays unpinned.
