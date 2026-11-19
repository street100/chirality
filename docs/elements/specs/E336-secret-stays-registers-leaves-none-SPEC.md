---
element: E336
slug: secret-stays-registers-leaves-none
title: **A secret stays in registers and leaves none behind**
design: arcs/parts/lowering-and-emit-LE55.md
status: audited
updated: 2026-11-18
---

# E336 SPEC: **A secret stays in registers and leaves none behind**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/lowering-and-emit-LE55.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Measured at `HEAD` `1d3e9838`, 2026-11-18. Paths are written as they stand, under
`lib/lowering/tal/`; step 0 says how the plan reads once `E330` has moved them. Most
targets are files `E301` creates (`place.chiral`, `place-check.chiral`,
`place-alloc.chiral`, `emit-packed.chiral`) or fields it adds (`tt-sec`, `NFn`'s
`secret`), so their shape is cited from `E301`'s audited SPEC and re-taken at step 0.
`records/author-calls.md:776` is ruled for full scope, so every path the design covers
has a step below and a gate row in §4: spill, call, return, continuation, fork refusal,
grow stub, signal, and the zero step.

## 1. Deliverable

- **After this runs:** the secrecy label carries a residency rung, `reg` by default and
  `mem` stated; `E301`'s placement checker refuses a store of a `reg` secret into memory,
  a secret-derived value outside the labelled set or at a weaker rung, a labelled
  argument at a parameter the callee does not label at an equal or stronger rung, a
  labelled result landing unlabelled, a secret live across a call outside the callee's
  kept registers, and a secret live across a syscall that duplicates the process; it
  tracks a content state per register and for the flags, and at every call, tail call,
  return, syscall and grow-stub step it refuses a dirty register, a secret it does not
  hand on, or dirty flags; the allocator inserts the zero steps the checker demands,
  each emitted as `sub r32, r32`, and names its reason when it cannot place a secret;
  every refusal is a compile failure naming its reason. A def with no label emits the
  bytes it emits today.
- **Chosen shape:** Shape C with Z2 (design §5, `:265-277`), obligations V1 to V8
  (§5a, `:279-396`), the refusal sum of §5b (`:397-416`), the `LE54` interface of §5b'
  (`:418-433`), the decisions of §5d (`:473-491`). Not re-argued here.
- **Non-goals:** the surface spelling of the rung and its producer before `K68` builds
  (design §5d row 2; step 10 waits on it); per-callee records with a non-empty `kept`
  (`emitted-speed/X23`); vector registers in the universe (`emitted-speed/X24`, §5d row
  7); a profile's placement requirement, disabled core dumps and debugger attach
  (`lowering-and-emit/LE58`, §5d row 11); hand-written typed blocks holding secrets
  (`lowering-and-emit/LE56`, §5d row 10); the kernel's register copy at rung 2
  (`ownership-and-trust/O14`); the full hardware observer (`key-custody/KC95`). Residue
  is in §5.

## 2. What the code forces

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `lib/lowering/tal/ssa.chiral:22-23` (`TalTy`) and `E301`'s `(tt-sec (t TalTy))` (`docs/elements/specs/E301-rd-packed-SPEC.md:450-451`) | the label carries one two-valued residency component | `tt-sec` does not exist until `E301` step 4; when it does, it is one constructor read through `tt-strip` everywhere but the collection (`E301 SPEC:69`) | agrees: `tt-sec` gains a first field, `(tt-sec (rung Rung) (t TalTy))`; `tt-strip` and `tt-label` read past it, so every strip seat `E301` lists is untouched |
| where `Rung` lives | not named | the rung is read by `ssa.chiral` (the type), `lib/typing/erased-nf.chiral` (`NFn`) and `E301`'s `place.chiral` (the checker). The three share one leaf today for the same reason: `lowering/mach/slot-width` is imported by `ssa.chiral:15`, `erased-nf.chiral:26`, `ir.chiral:14` and `mach.chiral:29` (`E259`'s precedent) | constrains: `Rung := (rung-reg) \| (rung-mem)` sits in a new leaf `lib/lowering/mach/rung.chiral` beside `slot-width`, importing `prelude` alone, with `rung-max` (the join, `reg` the stronger) and `rung-ge`. `rg-mem` is taken (`prog/gate-registration.chiral:787`), so the constructors are `rung-reg` and `rung-mem` |
| `lib/typing/erased-nf.chiral:53` (`NFn`) | `NFn`'s `secret` becomes a list of vreg and rung (design V1, `:286-293`); the callee's labelled argument and result positions read "off its `TalSig`'s `tt-sec`" (§5b', `:427`) | `(n-fn (name Str) (nparams I64) (nregs I64) (code NCode))`: no result types survive erasure; `E301` step 4 appends `secret (List I64)` and `E334` step 2 appends `callconv` (`docs/elements/specs/E334-calling-convention-on-functions-type-SPEC.md:48`) | constrains: `secret` is retyped to `(List (Pair I64 Rung))` and a new last field `(secret-rets (List (Pair I64 Rung)))` holds each labelled result position and its rung, collected from `TFn`'s `rets` (`ssa.chiral:43`); appended after whichever of `E301`'s and `E334`'s fields lands last |
| the parameter positions | V3 reads which parameters `g` labels | parameter k of a `ti-fn` is vreg k: hand functions read them so (`sys.chiral:728-737` reads 0 and 1) and `seed-env` numbers them first (`lib/lowering/upper/lower.chiral:212`) | agrees; the label map still carries the labelled parameter positions explicitly, so the checker does not lean on the numbering |
| `E301`'s label map in `emit-packed` and `emit-elf-m` (`E301 SPEC:429-433`, `:447-449`) and `place-check`'s L argument (`:286-288`) | V3 reads the callee's labelled positions at each call | the map is `(List (Pair Str (List I64)))`, one def's vregs; `place-check` sees only its own def's L | constrains: a record `SecSig := (sec-sig (vregs (List (Pair I64 Rung))) (params (List (Pair I64 Rung))) (rets (List (Pair I64 Rung))))` in `place.chiral`; the map is `(List (Pair Str SecSig))`; `place-check` takes the map and its own def's `SecSig`. After `E334` step 5 its signature reads `Mach -> CvTab -> (List (Pair Str SecSig)) -> TIFn -> SecSig -> I64 -> Cert -> PcR`. A label outside the map (hand, conformer, extern) has no labelled position, which is V3's `cv-own` case (design `:306-308`) |
| the store ops, `lib/lowering/mach/emit-core.chiral:164`, `:178`, `:183` | V2 refuses a `reg` secret as the stored operand of `alo`, `bpt`, `spt` | `ti-cona`'s fields reach `alo-cell` keyed `"alo"` (`:164`); `ti-bput`'s `val` keyed `"bpt"` (`:178`); `ti-sput`'s `val` keyed `"spt"` (`:183`). No other `TInstr` writes an operand into a heap cell (`lib/lowering/tal/ir.chiral:21-39`); a call's arguments past six go to the zone, which `E301`'s O10 already refuses for any member of L | agrees |
| `E301`'s `Step` and `Mv` (`E301 SPEC:273-276`) and the step list's lockstep with the walk (`:76-96`) | "`place.chiral`'s steps gain `(z loc)`" (design V6, `:364`) | a `Step` is `(step pre srcs dsts)`, one per walk point in the order `emit-code` emits; a constructor outside a walk point would break that lockstep; `pre` is the move list emitted before the step's instruction | constrains: the zero step is an arm of `Mv`, `(mv-zero (at Loc))`, inside a step's `pre`. It runs right before the leak step that needs it and keeps every walk point's count. `z` is a local binder in the same blob (`lib/lowering/x64/mach.chiral:1770`, `lib/typing/totality.chiral:91`), so the arm is `mv-zero`; `zr`, `mv-zero`, `RfWhy`, `rf-*`, `pw-rf`, `PaR`, `SecSig` and `rung.chiral` are free under `lib/` and `prog/` (grep at `1d3e9838`) |
| the Mach record, `lib/lowering/mach/mach.chiral:31-69` | a new key `zr` (V6) | the record is built positionally by both conformers, `x64` at `x64/mach.chiral:1871` and the listing Mach | constrains: `zr (-> I64 (List Asm))` taking a machine register, added to both conformers in one commit; the listing prints `zr %<name>` |
| the clobber table, `x64/mach.chiral:1442-1500`, retyped to machine registers with `x64-clobber-keys` by `E301` step 1 (`E301 SPEC:303-311`) | `zr`'s row "is `r` and the flags" (V6, `:366`) | the table maps a key to a fixed set; `zr`'s written register is its operand. `mv` meets the same fact: "a move with a register on either side emits one `mov` and answers key `mv`, set empty" (`E301 SPEC:112-113`), the destination being the step's own write | constrains: `zr`'s row is empty, its operand the step's own write; `E301`'s row T measures `zr` with the operand excluded from the parked set, as it measures `mv` |
| the flags | V5's transfer: a step with a source in L makes the flags dirty "when the op sets them"; a step with none makes "the flags it sets become clean" (`:331-337`) | nothing in the tree models flags: no value crosses a step in them (`docs/arcs/parts/emitted-speed-X19.md:384-393`) and the clobber table carries no flag column. The register half of V5 is sound because the table is a superset of what an encoding writes, so a public step leaves a dirty register dirty (`:333-335`). The flag half needs the opposite direction for its clean rule: a public step may clean the flags only if its encoding defines every status flag, and an over-approximate "sets flags" reading would clean flags it leaves holding secret bits. `xor` and `shl` each leave a status flag undefined (X86XOR:218 "The state of the AF flag is undefined."; X86SHIFT:551 "For a non-zero count, the AF flag is undefined."); the AND and IMUL pages are unpinned (FD-129 §4) | constrains: two facts in `place.chiral`. The keys whose encoding writes no flag are `mv` and `mvm` (`E301 SPEC:117-118`, "No `mv` encoding writes the flags"); a step of any other key with a source in L makes the flags dirty. The keys whose encoding defines all six status flags are `zr` alone, by X86SUB:219 "The OF, SF, ZF, AF, PF, and CF flags are set according to the result."; a step with no source in L leaves the flag state as it was. This is the design's own superset argument carried to the flags; it costs zero steps in labelled defs only. Widening the clean set by a key needs that key's last flag writer cited to a pinned page |
| the leak-step check point, `x64/mach.chiral:522-529` (`x-galo`) and the call, return and tail sequences `E301` simulates (`E301 SPEC:97-107`) | the check at a leak step reads the state "at that step" (`:342-344`) | `x-galo` writes `rax` and `rcx` before `call arena-grow` (`:525-529`); a call's or return's encoding moves its operands into place inside the step | constrains: at a call, tail call, return and syscall the check reads the content state after `pre` and after the step's simulated boundary sequence, so a register the sequence overwrites with a handed-on or public value needs no zero; at `alo` and `bnw` it reads the state after `pre`, before the step's own writes, which zeroes a dirty `rax` or `rcx` the encoding would overwrite anyway and is sound |
| the grow stub, `x64/mach.chiral:550-561` | pushes `rcx rsi rdi rdx r8 r9 r10 r11` (§2 machine facts) | bytes `51 56 57 52 41 50 41 51 41 52 41 53` at `:554`: exactly that set | agrees |
| the peephole, `x64/mach.chiral:1272-1348` | "no peephole rule matches `zr`" (V6) | `peep-hit` and `peep-hit-rcx` require both chunks at least seven bytes (`:1276-1280`); `zr` is two or three bytes (`29 /r`, `REX 45` for `r8` to `r15`, X86SUB:120-121, FD-129) in its own `a-bytes` chunk | agrees; gate row ZB1 runs a mutant peephole that deletes such a chunk |
| the zero step's width | `sub r32, r32` clears the register | a 32-bit operand write zero-extends into the full 64-bit register (FD-129, `records/findings.md:4285`) | agrees |
| `E301`'s allocator type `(-> Mach TIFn (List I64) I64 (Maybe Cert))` (`E301 SPEC:338`, `:431-432`) | `rf-pressure` and `rf-across` "come from the untrusted allocator" and name the walk index and the live members of L (§5b, `:406`, `:415-416`) | `none` carries no cause; `PlWhy`'s `pw-decline` names none (`E301 SPEC:280`) | constrains: the allocator returns `PaR := (pa-cert Cert) \| (pa-decline PlRef)`, an unlabelled def's decline carrying `pw-decline`; `emit-packed`'s allocator argument and `E301`'s mutant allocators retype in the same commit |
| `PlRef` and `pk-refuse` (`E301 SPEC:280-281`, `:433`) | a closed sum `RfWhy` beside `PlWhy`, reported through `pk-refuse` (§5b) | `PlRef := (pl-ref def idx vreg loc why)` with `why : PlWhy`; `E334` step 5 appends five arms to `PlWhy` | constrains: `PlWhy` gains one arm `(pw-rf (r RfWhy))`, so `PlRef`, `PcR` and `pk-refuse` keep their types; `RfWhy`'s arms carry their payloads (`rf-pressure` the live count and the free count, `rf-across` the callee name or syscall number, `rf-param` the callee, index and parameter rung or none, `rf-result` the callee and index, `rf-store` the key, `rf-zero` the register or the flags, `rf-flow` the destination, `rf-discipline`, `rf-boxed` the binder and type text) and one text function in `skip-diag`'s pattern prints each with its remedy |
| `lib/lowering/tal/sys.chiral:460-463` (`nb-sys-fork`) and `ir.chiral:35-38` | V4 reaches no compiled step today | `ti-sys` lives only in hand functions; the program's `fork` is a call to hand `nb-sys-fork`, so V3's across-call rule covers it | agrees: V4's refusal is gated over a hand-built certified fixture; `LE56` (designed at `5c1ab83a`) is its first compiled reader |
| `sys.chiral:728-737` (`nb-signal`) | no handler frame is ever written (§2, §5c) | the act cell is 152 zeroed bytes with the handler at offset 0 and `sa_flags` at offset 8 left zero; the extern admits any `I64` | agrees; the claim rests on the kernel refusing a handler without `SA_RESTORER`, whose source is unpinned (design §7), so gate row ZS1 measures it on the running kernel and runs a mutant `nb-signal` that sets the flag |
| the label seat, `lower.chiral:35-49` (`ttype`) | V1 sets the rung where `tt-sec` is set from the surface label | no surface type carries a label, and `E301` step 4 gives `lower.chiral` strips and no producer (`E301 SPEC:69`) | agrees: V1 and ZL1 wait on `K68` (step 10) |
| `E319`'s certificate entries (`docs/elements/specs/E319-checked-continuation-primitive-lower-level-SPEC.md:228-237`) | V5 enters each continuation body with unnamed registers dirty in a def with L non-empty; V8 checks a jump's moves (`:353-356`, `:388-390`) | `E319` step 6 has `Cert` consume one entry per continuation at `ti-cont`, `place-check` compare a jump's `pre` at the entry and walk each body once from its entry | agrees: both rules sit at those two points |
| Phase 98, `E301`'s gate (`E301 SPEC:508-517`) | the gate is "rows added to `E301`'s Phase 98" (design `:542`), named A1, R, P, E1, L1 | Phase 98 is "a placement is checked before it is emitted (E301)" (`E301 SPEC:510`), its front end, judge, check probe and sentinel generator all files `E301` creates and has not built, in 294b32ac's lane; it names A1, A2, B, D, E, S, T and K1 to K19 (`E301 SPEC:518-604`), and `E334`'s phase names A0, A1, E1, E2, J1 to J10, K1, P1 to P8, PJ2, PJ10. Precedent puts a second element's rows in a phase of its own: `E288` refused "reshaping `E259`'s gate to carry another element's rows" and took Phase 84, as `E84` and `E276` did (`docs/elements/specs/E288-hbufs-16-bit-stores-proven-SPEC.md:62`); `E308` keeps a row "once, in Phase 109, since a Phase 77 copy would restate it" (`E308 SPEC:49`); `E334`, which extends the same checker, took its own phase. The number is the first colliding with nothing (`records/author-calls.md:73`, ruled 2026-09-06): the highest `run_phase` line is 122 (`tools/test/run-tests.sh:432` at `b9553cad`); SPECs claim through 129, which two claim (`E334 SPEC`, its step 0 and its named phase; `docs/elements/specs/E332-peel-census-SPEC.md:66`); 130 appears in no SPEC, design, `records/` or `.planning/` file (grep at `b9553cad`). One leg cannot move: `E301`'s row T enumerates `x64-clobber-keys`, "so a key the table answers cannot go unmeasured" (`E301 SPEC:598-603`), and step 2 adds `zr` to that list | constrains: Phase 131, `tools/test/resid.sh` behind `prog/gate-resid.chiral`, probe `tools/test/samples/e336/resid-probe.prog` built the way `E301`'s check probe is, created by whichever step of this element lands first. ZT1 is row T's `zr` leg in Phase 98, its mutant added to `rd-packed.sh`. The rows keep the `Z` prefix (ZA, ZR, ZP, ZE, ZL, ZS) so they stay distinct from `E301`'s and `E334`'s names, which cross-cite |

**Constraints carried into §3:** the `rung.chiral` leaf; `NFn`'s `secret-rets`; `SecSig`
and the retyped label map; `mv-zero` as an `Mv` arm; `zr`'s empty clobber row; the two
flag sets; the check point per leak-step kind; `PaR` and `pw-rf`; Phase 131 and the `Z`
prefix.

**Refusals:** none. The flag rule above reads the design's "the flags it sets become
clean" as "the flags a step defines in full", the reading its own register argument
gives; the design could state it in V5 at its next touch, and nothing here waits on that.
Two placements depart from the design's text and are reported here. The gate sits in
Phase 131 where design `:542` says Phase 98, for the reasons in the row above. The order
refines design `:584` ("after `E330`, `E301` and `E334` build"): steps 1 to 5 read
nothing of `E334` and step 9 reads nothing of this element's code, so step 0 lets them
land earlier; every step that reads `E334` still waits on it.

**Prior art for what this SPEC settles.** Jasmin zeroizes registers and flags at an
export function's exit on request, with no analysis, since the targets are known
(JASMINZERO24:909 through FD-202 §5, `records/findings.md:5973`); the instruction it
emits for the flags was not read, so V6's choice of `sub` rests on the SDM pages pinned
under FD-129 (X86SUB:219, X86XOR:218), which the design's §7 listed as unpinned. FD-202's
NOT FOUND (`:5979`) stands for a validator that checks register zeroization and for the
narrowed no-spill rule; the content state, the flag rule and the per-kind leak checks have
no published counterpart, so their Z rows and mutants are their whole evidence. No pinned
source states the x86-64 kernel's refusal of a handler without `SA_RESTORER`
(`records/findings.md` searched for `SA_RESTORER` and `signal_64` at `1d3e9838`, no
match); ZS1 measures the behaviour and the pin stays owed (§5).

## 3. Change plan (ordered, commit-sized)

**The build rule** (`docs/definitions/working-discipline.md:15-50`). Every step touching
`lib/` or `prog/` builds `C1` from the step's blob with `bin/chirality-bin`, `C2` from
`C1`, a non-empty check before each `cmp`, `(ulimit -s unlimited; …)` on every build, a
stop at `C4`, and a promotion under the lock. **Every step expects `C1 == C2`.** No
compiled def carries a label until `K68` builds, so no zero step, store refusal or call
rule reaches the compiler's own image, and the new Mach field moves no byte. A
`C1 != C2` is a moved byte in an unlabelled def: `E301`'s row E names the site, and the
step stops for repair with no third generation. Compiles run under
`tools/contain/contain.sh`, one at a time; the suite runs there with the time cap the
promotion lock's latest note states. Each step lands as one commit pathspecced to its
files, the suite file's hunk staged alone.

Sizes are lines added or changed. The total is about 430 of code and 610 of gate against
the design's 320 and 290: the growth is the `PaR` ripple through `E301`'s allocator and
mutants (about 15), `SecSig` and the census (about 20), the two flag sets (about 10), one
mutant per leak-step kind, the executed signal row (about 45) and the executed zero row's
raw probe (about 60). Phase 131's front end, judge skeleton and `run_phase` line add about
60 of gate to whichever step lands first, so the gate totals about 670. The trusted
checker, `place.chiral` with `place-check.chiral`, grows by about 185 over `E301`'s 460 and
`E334`'s 80 (`place-check` about 141: steps 2 to 6 and 8 give 6, 37, 30, 45, 8 and 15;
`place.chiral` about 44: `SecSig`, step 2's 30 and the census's 8); each step's commit
reports `wc -l` of the two, and an overrun of this SPEC's per-step figure is named there
and in §5.

### Step 0: preconditions (no commit)

- **The dependencies, each with its lane.**
  - **`K68`** (`crypto-primitives/K68`, the crypto lane, `open`, unminted,
    `docs/arcs/crypto-primitives-arc.md:1346`). Its carrier waits on `GS2`
    (`enforcement/N56`, the enforcement lane, `open`, `docs/arcs/enforcement-arc.md:610`),
    `K66`, `KL1` and `KL2`. V1 and ZL1 wait with it: step 10 alone. The residency
    component is a requirement on `GS2`'s signature (design §7, `:615-620`).
  - **`E301`** (`emitted-speed/X19`, 294b32ac's lane, SPEC `audited`, unbuilt). Every
    file this element extends is `E301`'s: steps 1 to 8 need `E301` step 4 landed
    (`tt-sec`, `NFn`'s `secret`, `emit-packed`, the label map), and step 2 also its step
    3 (the `Loc`-typed Mach and the walker emitting `pre`). Step 9 needs no `E301` step:
    it builds in `prog/zero-subject.chiral`'s pattern, which `E301`'s sentinel generator
    also follows (`E301 SPEC:466-468`), and in Phase 131, which it creates if it lands
    first. This run edits no `E301` file.
  - **`E334`** (`lowering-and-emit/LE54`, 5ac3cc62's lane, SPEC `audited` at `b9553cad`,
    unbuilt). Step 6 needs `E334` step 5 (`CvTab` in `place-check`, `Rg.kept`, the
    syscall drop by `conv-linux-sys`); step 7's kept placement needs step 6. Steps 1 to 5
    read nothing of `E334`. Both elements append to `NFn`, `PlWhy` and `place-check`'s
    signature: whichever lands second appends after the other and re-takes the lines.
  - **`E330`** (`lowering-and-emit/LE51`, 5ac3cc62's lane, SPEC `audited`, unbuilt; its
    promotions serialize under the lock with every other lane's; of the three 294b32ac
    promotions it was queued behind, `E269` and `E271` built 2026-11-18 and `E270` is at
    `design`, `docs/elements/ledger.md:522-524`). It `git mv`s
    `lib/lowering/tal/` to `lib/lowering/lower/` and renames `TalTy` to `LowerTy`,
    `TalSig` to `LowerSig` (`docs/elements/specs/E330-chirality-lower-defined-built-SPEC.md:376-432`).
    Read after it, every `tal/` path here sits under `lower/` with its basename
    unchanged and every `TalTy` reads `LowerTy`. Steps 1 to 8 and 10 start after its last
    promotion. Step 9 touches no moved file but `nb-signal`'s home, which `E330`'s sweep
    re-paths, so it may land either side. Step 7 writes the value grain's paragraph into
    `docs/definitions/lower.md`, which `E330` step 1 creates (`E330 SPEC:342-364`).
  - **`E319`** (`lowering-and-emit/LE52`, SPEC `audited`, unbuilt, on the memopts track's
    build chain after `E266`, `E318`, `E264`). Step 8 needs `E319` step 6 (each
    continuation's entry in `Cert`, `place-check` comparing at a jump), and `E334` step 6
    where that step carries the jump's record.
- **Which steps land before which.** 1, 2, 3, 4, 5 in order; 6 after 5 and `E334` step 5;
  7 after 6; 8 after 5 and `E319` step 6, either side of 6 and 7 (its allocator half
  after 7 if 7 has landed, else carried by 7); 9 any time, the one step that can land
  before `E301`; 10 after 1 and `K68`. Every intermediate tree builds: each step adds
  arms, fields or clauses that no compiled def reaches while L is empty, each type
  change ripples through its readers in the same commit (`tt-sec` and `NFn` in step 1,
  `PaR` in step 2), and the only cross-element seats, `NFn`, `PlWhy`, `place-check`'s
  signature and the Mach record, are appended by whichever element lands second.
  **The one interval to name:** if `E319` step 6 lands after this element's step 5 and
  before step 8, its entry walk meets the content state. It lands with step 8's entry
  clause (unnamed registers `cs-dirty`, the flags dirty, in a def with L non-empty;
  every register clean in a def with L empty), carried in `E319`'s step-6 commit or
  in a commit of this element's ahead of it; an entry entered clean in a labelled def is
  the defect ZR15 convicts. Until step 8 lands, ZR15, ZR16 and ZP6 do not run, unless `E319`'s step 6 lands first carrying the entry clause with ZR15 (`E319` SPEC, record LE-18).
- **The lock.** Before each promoting step, wait for any live `LOCK bin/chirality-bin` in
  `.planning/DISPATCH-QUEUE.md` to release, append the `LOCK` line naming this element and
  step, and after the landing commit the `RELEASE` line with commit, binary sha8 and size.
  One lock per step; one lib-touching build in flight across all lanes.
- **A worktree of HEAD**, outside the shared tree; no other session's hunk staged.
- **The base is its own fixpoint** in the worktree, `C0` from the base blob equal to
  `bin/chirality-bin` after a non-empty check, or stop.
- **Every cited line re-taken** over `E301`'s, `E334`'s, `E330`'s and `E319`'s landings:
  re-grep `(tt-sec `, `(n-fn `, `(mv `, `(pl-ref `, `PlWhy`, `place-check`, `place-alloc`,
  `emit-packed`, `x64-clobber-keys`, `(mach ` and every Mach field's call sites; re-grep
  `lib/` and `prog/` for the names §2 found free. Write the moved lines into the step-1
  commit.
- **The baseline:** one suite run in the worktree, its totals line saved; Phase 98's and
  `E334`'s phase's rows read into the gate-check baseline; Phase 131 absent. ZP6's
  sha256 is recorded at step 8's base (§4), since no continuation exists before `E319`
  step 6.
- **The phase number** re-grepped across `tools/test/run-tests.sh`,
  `docs/elements/specs/`, `docs/arcs/parts/` and `records/` before the first step of
  this element lands; if 130 went, take the next free number and say so in the commit.

### Step 1: the rung on the label, carried to the emit entry

- **Target:** new `lib/lowering/mach/rung.chiral`; `lib/lowering/tal/ssa.chiral`
  (`tt-sec`, `tt-strip`, `tt-label`); `lib/typing/erased-nf.chiral:53`;
  `lib/lowering/tal/erase.chiral` (`erase-fn-code`'s collection); `lib/lowering/tal/reify.chiral`
  (`n-fn`'s binder); `prog/e265-transparent.prog` and `prog/e263-n-ary-return.prog`
  (`n-fn` binders and constructions); `E301`'s `lib/lowering/mach/place.chiral`
  (`SecSig`), `place-check.chiral` (signature), `emit-packed.chiral` (map type);
  `lib/lowering/compile-emit.chiral` (`emit-elf-m`'s map builder); the probe and judge.
- **Change:**
  - `rung.chiral`: `Rung`, `rung-max`, `rung-ge`, `rung-text`.
  - `ssa.chiral` imports it; `(tt-sec (rung Rung) (t TalTy))`; `tt-label` takes the
    rung, and labelling an already labelled type keeps the stronger rung, so it never
    nests.
  - `NFn`: `secret` retyped to `(List (Pair I64 Rung))`; `(secret-rets (List (Pair I64 Rung)))`
    appended. `erase-fn-code` collects each labelled vreg with its rung as `E301` collects
    the vreg, and each labelled result position of `TFn`'s `rets` with its rung.
  - `place.chiral`: `SecSig` and `sec-sig-of : I64 -> (List (Pair I64 Rung)) -> (List (Pair I64 Rung)) -> SecSig`
    (the parameter positions are the vregs below `nparams`). `emit-elf-m` builds the map
    as `(List (Pair Str SecSig))` from `nfns`; `emit-packed` and `place-check` take it,
    `place-check` its own def's `SecSig` in place of `(List I64)`; every reading of L in
    `E301`'s checker reads the vregs of `SecSig`, so O1 to O10 are unchanged.
  - Rows ZK1, ZK2 (§4).
- **Size:** about 50: `rung.chiral` 12, `ssa` 6, `erase` 15, `erased-nf`, `reify` and the
  fixtures 6, the map and signatures 11; the gate 40. S.
- **Build:** every label clear, so `C1 == C2`; Phase 98 and `E334`'s phase green with
  `E301`'s K19 (g) and (h) on the new types; Phase 131 green with ZK1 and ZK2.

### Step 2: the zero step, its Mach key and its emission; the reasons as data

- **Target:** `E301`'s `place.chiral` (`Mv`, `PlWhy`, new `RfWhy`, `PaR`, the flag sets,
  the duplicating syscalls, the leak-step predicate); `lib/lowering/mach/mach.chiral`
  (the record); `lib/lowering/x64/mach.chiral` (the `zr` encoder, the `x64` record, the
  clobber key list); `lib/lowering/listing/mach.chiral`; `lib/lowering/mach/emit-core.chiral`
  (the `pre` emitter `E301` step 3 writes); `E301`'s `place-alloc.chiral`,
  `emit-packed.chiral` and mutant allocators (`PaR`); `place-check.chiral` (the `pre`
  walk reads `mv-zero`); `lib/lowering/skip-diag.chiral` (the reason text); the probe and
  judge.
- **Change:**
  - `place.chiral`: `Mv` gains `(mv-zero (at Loc))`. `RfWhy` with the nine arms of §2's
    row; `PlWhy` gains `(pw-rf (r RfWhy))`. `PaR := (pa-cert Cert) | (pa-decline PlRef)`.
    The flag facts as data: `flag-quiet-keys` `mv mvm`, `flag-define-keys` `zr`, each
    cited in a comment to its source (§2). `dup-syscalls` `56 57 58 435` (`clone`,
    `fork`, `vfork`, `clone3`; design V4). `leak-key? : Str -> Bool`, true for `cal`,
    `tca`, `ret`, `sys`, `alo`, `bnw` and `E263`'s forms that read as `cal` and `ret`.
  - `mach.chiral`: `zr (-> I64 (List Asm))` with its projector.
  - `x64/mach.chiral`: `x-zr r` is `29 modrm(11, lo3 r, lo3 r)` with the prefix `45` when
    `r >= 8`, one `a-bytes` chunk (X86SUB:120-121); `zr` in the `x64` record;
    `"zr"` in `x64-clobber-keys` with the empty set.
  - `listing/mach.chiral`: `zr` prints `zr %<name>`.
  - `emit-core.chiral`: the `pre` emitter encodes `(mv-zero (l-reg r))` through
    `(mach-zr m) r`; any other location halts by name (the checker refuses it first).
  - `place-check.chiral`: in a `pre` walk, `mv-zero` on `(l-reg r)` drops `r` from the map;
    on any other location `pw-shape`. The content state arrives at step 5.
  - The allocator returns `PaR`; `emit-packed` reads `pa-decline`'s `PlRef` where it read
    `none`; each `E301` mutant allocator returns `PaR`.
  - Rows ZB1, ZT1 (§4).
- **Size:** about 80: `place.chiral` 30, the Mach and both conformers 18, `emit-core` 6,
  `place-check` 6, the `PaR` ripple 15, `skip-diag` 5; the gate 60. M.
- **Build:** no certificate the shipping allocator returns holds `mv-zero`, so `C1 == C2`;
  Phase 98's `E301` rows (T among them, with its new `zr` leg, ZT1) and `E334`'s phase
  green; Phase 131 green with ZB1.

### Step 3: stores and label closure inside a def (V2, V8)

- **Target:** `E301`'s `place-check.chiral`; the probe and judge.
- **Change:**
  - V2: at a step keyed `alo`, `bpt` or `spt`, a stored operand (an `alo` field, `bpt`'s
    and `spt`'s `val`) that is a `rung-reg` member of L is `pw-rf (rf-store key)`; a
    `rung-mem` member is admitted.
  - V8, the step clause: at every step with a destination, if any source is in L, each
    destination is in L at a rung `rung-ge` the `rung-max` of the labelled sources, else
    `pw-rf (rf-flow dst)`. This reaches `ti-prim`, `ti-bget`, `ti-sget`, `ti-blen`,
    `ti-bptr`, `ti-bnew` on a labelled length, and a `mv` whose source holds a member of L
    (the move keeps the vreg, so it holds by construction and costs no line). The case
    clause: at a bind step whose scrutinee is in L, each bind destination is in L, else
    `rf-flow`. A call's arguments and results, a return and a jump are V3's and step 8's.
  - Rows ZR1, ZP3, ZR2, ZR3 (§4).
- **Size:** about 37 in `place-check`; the gate 70. M.
- **Build:** L is empty on every compiled def, so `C1 == C2`; Phases 98 and 130 green.

### Step 4: the call rule and the duplicating syscall (V3 without `kept`, V4)

- **Target:** `E301`'s `place-check.chiral`; the probe and judge.
- **Change:**
  - V3 at `cal` (and `E263`'s n-ary form) to `g`: argument k in L at a position `g`'s
    `SecSig` labels with a rung `rung-ge` the argument's, else `pw-rf (rf-param g k r)`
    with `r` the parameter's rung or none; a result position `g` labels lands in a
    destination in L at that rung or stronger, and a destination in L reads only a
    labelled result, else `rf-result`. A label outside the map labels nothing.
  - V3 at `tca` to `g`: the argument clause; every result position `g` labels is labelled
    by the def's own `SecSig` at that rung or stronger, else `rf-result`.
  - V3 at `ret` (and `E263`'s n-ary return and the table return): a member of L sits only
    at a result position the def's `SecSig` labels, at that rung or stronger, else
    `rf-flow`.
  - O10's refusal of a member of L live across any call stays whole until step 6.
  - V4 at `sys` with number `n`: no member of L among the arguments (`rf-param`, the
    syscall labels none); if `n` is in `dup-syscalls`, any member of L live after the step
    is `pw-rf (rf-across n)`; otherwise a live member of L outside the step's clobber set
    is admitted, the kernel copy being the rung-1 limit (design §5c).
  - Rows ZR4 to ZR7, ZP2, ZP7 (§4).
- **Size:** about 30 in `place-check`; the gate 80. M.
- **Build:** `C1 == C2`; Phase 98, `E334`'s phase and Phase 131 green.

### Step 5: the content state and the leak-step check (V5, V6's checker half)

- **Target:** `E301`'s `place-check.chiral`; the probe and judge.
- **Change:**
  - A content state `Cs := (cs-v (v I64)) | (cs-zero) | (cs-clean) | (cs-dirty)` for each
    of the sixteen general registers and one for the flags, threaded beside `E301`'s map
    and handed to each branch as a copy. A register holding its entry value reads
    `(cs-v (-1 - r))`.
  - Entry: every register clean and the flags clean in a def with L empty; in a def with
    L non-empty, each parameter's register `cs-v` its vreg, each callee-saved register its
    entry pseudo-vreg, every other register clean (the caller zeroed its dirt at the call,
    by the induction below) and the flags clean.
  - Transfer per step, after `pre` (a `mv` sets its destination `cs-v`, a `mv-zero` sets
    its register `cs-zero`, and also the flags clean, `zr` being in `flag-define-keys`):
    with any source in L, every register in the key's clobber set that receives no
    destination becomes dirty, and the flags dirty unless the key is in
    `flag-quiet-keys`; with no source in L, a dirty register in the clobber set stays
    dirty, every other register in it becomes clean, and the flags keep their state; a
    destination register becomes `cs-v` its vreg in both cases; a register whose vreg dies
    keeps `cs-v` that vreg. A call's clobber set becomes clean whatever the sources, by
    the induction (design `:357-362`): a checked callee zeroes its own dirt, and a
    callee outside the map receives no member of L by V3.
  - The check at a leak step (`leak-key?`), at the point §2 fixes per kind: every
    register `cs-dirty`, or `cs-v` a member of L the step does not admit, must be
    `cs-zero`, else `pw-rf (rf-zero r)`; the flags must be clean, else `rf-zero` naming
    the flags. Admitted: an argument at a labelled parameter and a result at a labelled
    position (V3); a live member outside the step's clobber set at a non-duplicating
    syscall (V4); at `alo` and `bnw`, a live member outside the grow stub's pushed set and
    the step's clobber set (the grow-stub rule, design `:345-352`, O10's own set).
  - Rows ZR8 to ZR12, ZP4, ZP5, ZP8 (§4).
- **Size:** about 45 in `place-check`; the gate 90. M.
- **Build:** a def with L empty never makes a register dirty, so the check passes it with
  no zero step and `C1 == C2`; Phases 98 and 130 green, `E301`'s A1 and A2 unchanged.

### Step 6: a secret across a call in a kept register (V3's `kept` clause)

- **Target:** `E301`'s `place-check.chiral` after `E334` step 5; the probe and judge.
- **Change:** O10's across-call clause and V3: a member of L live across a call to `g`
  is admitted only in a register of `g`'s row `kept` (`E334`'s `CvTab`); `saved` is
  excluded. At `sys`, the live set is admitted in `conv-linux-sys.kept`, read through
  the same table, the duplicating numbers still refused. Step 5's leak-step check gains
  the same admission at a call: a member of L live across it in a register of `g`'s
  `kept` is not required zero, since without this clause the check would refuse with
  `rf-zero` the value O10 now admits. With every row `cv-own` (`kept` empty) this
  refuses what O10 refused, so `E301`'s K19 (b) holds unchanged.
- **Rows:** ZP1, ZR13, ZR14 (§4).
- **Size:** about 10 in `place-check`; the gate 40. S.
- **Build:** `C1 == C2`; Phase 98, `E334`'s phase and Phase 131 green.

### Step 7: the allocator inserts zero steps, keeps secrets in kept registers, names its reasons

- **Target:** `E301`'s `place-alloc.chiral` and `emit-packed.chiral`; `place.chiral`
  (the census); `docs/definitions/lower.md`; the probe, judge and new
  `tools/test/samples/e336/zero-exec.prog`.
- **Change:**
  - `place-alloc`, in a def with L non-empty: its own forward pass marks a register dirty
    when a step with a labelled source writes it, and the flags likewise; in each leak
    step's `pre`, after its placement moves, a `mv-zero` for every register it holds dirty
    or holding a member of L not handed on, and one for the flags when they are dirty (on
    `rax`, or on a register already being zeroed). The pass is the allocator's own; it
    imports nothing of `place-check`, so the checker grades it. A member of L live across
    a call takes a register in the callee's `kept`; with none free it declines with
    `pw-rf (rf-across g)`. Where the live members of L outnumber the registers free at a
    point, it declines with `pw-rf (rf-pressure n free)` at that walk index. A def with
    L empty is placed exactly as before.
  - `emit-packed`: `pk-refuse` carries the decline's `PlRef` for a labelled def; the
    discipline guard's `PlRef` carries `pw-rf (rf-discipline)` (V7, its text only).
  - `place.chiral`: `sec-census : (List (Pair Str SecSig)) -> (List (Pair Str (Pair Bool Bool)))`,
    per def whether L is non-empty and whether any `rung-mem` appears, the export §5d row
    11 sends to `LE58`.
  - `lower.md` gains the value grain's paragraph: the rung, V2 to V8, the zero step, the
    reasons and the rung-1 limits of §5c, cited to the design (design §6, Order, `:584-587`).
  - Rows ZA2, ZD1, ZC1, ZE1 (§4).
- **Size:** about 98: `place-alloc` 70, `emit-packed` 5, the census 8, `lower.md` 15; the
  gate 110. L.
- **Build:** a def with L empty is placed as before, so `C1 == C2` whether or not
  `E301` step 5 has made `p-packed` shipping; `E301`'s A2 counts equal step 0's; Phases 98
  and 130 green.

### Step 8: continuations (V5's entry rule, V8 at a jump)

- **Target:** `E301`'s `place-check.chiral` and `place-alloc.chiral` after `E319` step 6;
  the probe and judge.
- **Change:** at each continuation entry `E319`'s `Cert` names, in a def with L non-empty,
  each register the entry does not name enters `cs-dirty` and the flags dirty; in a def
  with L empty every register enters clean. At a jump, after its `pre`, a member of L
  moved into an entry parameter the entry does not label, or labels at a weaker rung, is
  `rf-flow`; the entry's labels are the parameters' membership in L. The allocator zeroes
  the dirt an entry brings in before the next leak step on each path. If `E319` step 6
  carried the entry clause (step 0, the interval), this step adds the jump clause and the
  allocator half alone.
- **Rows:** ZR15, ZR16, ZP6 (§4); ZP6's sha256 recorded at this step's base, before its
  edit, and written into the commit with its origin.
- **Size:** about 25: `place-check` 15, `place-alloc` 10; the gate 50. S.
- **Build:** `C1 == C2`; Phases 98, 119 and 130 green.

### Step 9: the signal path, measured (gate only)

- **Target:** new `tools/test/samples/e336/signal-probe.prog`; Phase 131's judge and front
  end, created here with the `run_phase 131` line if no step of this element has landed.
- **Change:** the probe assembles, in `prog/zero-subject.chiral`'s pattern (hand `TIFn`s
  emitted with the runtime linked, written as an ELF), a program whose entry forms a hand
  handler label's address, calls `nb-signal` with signal 4 (`SIGILL`) and that address,
  then executes a raw `ud2` (`0F 0B`); the handler label calls `nb-sys-exit-group` with
  42. The front end runs it under `ulimit -c 0` and reads the status. Row ZS1 (§4).
  **The address has no `TInstr`:** the Mach's `lea` (`x64/mach.chiral:758`) is reached
  only from `ti-lit` with a literal's label (`lib/lowering/mach/emit-core.chiral:175`),
  so the generator splices one `(mach-lea m) d "<handler>"` chunk into the entry's
  `List Asm` before assembly. If no emit entry the generator can reach takes that list,
  the step stops and reports the route it needs.
- **Size:** about 45: the probe 25, the judge 10, the front end 10; plus Phase 131's
  scaffolding if this step lands first (§3's opening). S.
- **Build:** no module of the compiler's closure changes; the `prog/compiler.prog` blob
  with the step's edits equals the blob without them (`E301` step 2's check), nothing is
  promoted, no lock taken.

### Step 10: the rung at the surface seat (V1) and the end-to-end row (after `K68`)

- **Precondition:** `K68` built with a carrier that holds the residency component
  (design §5d rows 1 to 5, 12). A `GS2` that cannot carry it reopens §5d row 1, a revisit
  on the design before this step starts.
- **Target:** `lib/lowering/upper/lower.chiral` (the seat `K68` gives `tt-sec`); the
  probe and judge.
- **Change:** where the seat sets `tt-sec`, it sets the rung `K68`'s label states, `reg`
  when unstated, and refuses a `reg` label on a type whose lowered form is a cell pointer
  (`tt-str`, `tt-bytes`, a `tt-data` with a constructor carrying a field) with
  `rf-boxed` naming the binder and the type and printing "unbox to words, or state the
  `mem` rung"; words, immediate tags and the products `E264` and `E265` flatten pass. The
  refusal fails the compile through the front's failure path, with no bytes.
- **Rows:** ZL1 (§4).
- **Size:** about 60 in `lower.chiral`; the gate 30. M.
- **Build:** the compiler's own defs carry no surface label, so `C1 == C2`.

## 4. Conformance gate

- **Baseline:** Phase 131 absent; Phase 98 as `E301` lands it; `E334`'s phase as `E334`
  lands it; the suite's totals line at step 0.
- **Named phase:** Phase 131, `run_phase 131 "a secret stays in registers and leaves none
  behind (E336)" resid.sh`, judge `prog/gate-resid.chiral` built through `judge_build`
  (`records/author-calls.md:546`), its fixtures under `tools/test/samples/e336/`, the
  checker fixtures in `resid-probe.prog` (§2, the Phase 98 row). ZT1 alone is a leg of
  `E301`'s row T in Phase 98, its mutant added to `tools/test/rd-packed.sh`. Every label
  is hand-set in a fixture until step 10, in `E301`'s K19 pattern (`E301 SPEC:563-568`).
  Expected values are derived along paths that never call what they check, or labelled
  with their origin (`:547`). Each mutant is a scratch `lib/` with one named edit; checker
  mutants rebuild only the probe, emission mutants rebuild the probe and the sentinel
  programs (about one `C1` each, under `tools/contain/contain.sh`); every mutant runs on
  every suite run and reddens exactly its predicted red set. The cell below names the row
  each mutant is aimed at. Where a mutant reaches more rows, its set is: `x-zr` returning
  nil {ZB1, ZP4, ZE1}; the peephole mutant {ZB1, ZE1}; each ZR8 kind mutant {its ZR8
  fixture, and ZR9, ZR11, ZR15 for the return kind, ZR10 for the tail-call kind}; the
  mutant leaving the state unchanged at `mv-zero` {ZP4, ZA2, ZE1}. Each step's commit records
  every set as measured, and a set that differs from this list is named there and in §5.

| row | step | path | what it reads | expected | mutant, and what it breaks |
|---|---|---|---|---|---|
| ZK1 | 1 | carriage | a hand `TFn` with `tt-sec` at `reg` on a parameter and a bind field, at `mem` on a constant, and on a result, through `erase-fn` | `secret` holds the three vregs with their rungs; `secret-rets` holds the result position at its rung | `erase-fn-code` writing `rung-reg` for every vreg; the collection skipping `rets` |
| ZK2 | 1 | the label map | hand `NFn`s through `emit-elf-m`'s map builder | each def's `SecSig`, parameters below `nparams` | the builder leaving `params` empty |
| ZB1 | 2 | the zero step | a hand certificate with `mv-zero` on `rax`, `rbx`, `r8`, `r15` in a return's `pre`, emitted through the certificate walker with `x64-peep` on; its listing | bytes `29 C0`, `29 DB`, `45 29 C0`, `45 29 FF` before the return; the listing prints four `zr` lines | `x-zr` returning nil; a peephole rule deleting any chunk of two or three bytes beginning `29` or `45 29` |
| ZT1 | 2 | the clobber row | `E301`'s row T on key `zr`, sentinels parked in every universe register but the operand | 0 changed | `x-zr` encoding `lo3 (r + 1)` as its source and destination |
| ZR1 | 3 | store (V2) | a `rung-reg` member of L as a `bpt` value, an `spt` value and an `alo` field, one fixture each | `rf-store` naming the key, at its walk index | V2 skipped |
| ZP3 | 3 | store admitted | a `rung-mem` member in each of the three | accepted | V2 refusing every member of L |
| ZR2 | 3 | closure (V8) | (a) a `ti-prim` with a labelled source and an unlabelled destination; (b) a `reg` source into a `mem` destination; (c) `ti-bget`, `ti-blen`, `ti-bptr` on a labelled pointer into an unlabelled destination; (d) a secret-derived value annotated unlabelled and placed in a spill slot | `rf-flow` each; (d) refused before O10, which passes an unlabelled spill | V8's step clause skipped |
| ZR3 | 3 | closure at a case | a case on a labelled scrutinee binding a field into an unlabelled destination | `rf-flow` | V8's case clause skipped |
| ZR4 | 4 | call argument (V3) | a labelled argument at an unlabelled parameter; a `reg` argument at a `mem` parameter; a labelled argument to a hand callee | `rf-param` each | V3's argument clause skipped |
| ZR5 | 4 | call result (V3) | a labelled result into an unlabelled destination; an unlabelled result into a labelled destination | `rf-result` each | V3's result clause skipped |
| ZR6 | 4 | return and tail (V3) | (a) a return placing a member of L at a result the def leaves unlabelled, and a `reg` member at a `mem` result; (b) a tail call to a `g` whose labelled result the def does not label | (a) `rf-flow`; (b) `rf-result` | (a) the return clause skipped; (b) the tail clause skipped |
| ZP2 | 4 | labelled callee | a labelled argument and result through a labelled callee at equal rungs; a `mem` argument at a `reg` parameter | accepted | V3 refusing every labelled argument |
| ZR7 | 4 | fork (V4, V3) | (a) a member of L live across a hand-built `ti-sys 57` in a certified fixture; (b) the same at 56, 58, 435; (c) a member of L live across a call to `nb-sys-fork` | (a), (b) `rf-across` naming the number; (c) `pw-secret` at the call | `dup-syscalls` emptied, reddening (a) and (b); for (c), `E301`'s MC17 edit (O10 skipped, `E301 SPEC:636`) run in this phase |
| ZP7 | 4 | a plain syscall | a member of L live across a hand-built `ti-sys 0` in `rbx` | accepted | V4 refusing every syscall with L live |
| ZR8 | 5 | dirty scratch (V5) | `rax` dirty after an ALU op on a secret, then one leak step: a return, a call, a tail call, a `ti-sys`, an `alo`, a `bnw`, one fixture each | `rf-zero` naming `rax` at that step | six mutants, the check skipped at one kind each, each reddening its own fixture |
| ZR9 | 5 | flags | a labelled `add` whose result is dead, then public constants placed in `rax`, `rcx` and the result's register, then a return with no zero step | `rf-zero` naming the flags | the flag state never set dirty |
| ZR10 | 5 | a dead secret | a secret's last use, then a tail call with its register untouched | `rf-zero` naming that register | a dying vreg's register set clean |
| ZR11 | 5 | the superset rule | a labelled op dirtying `rcx`, a public op whose key's set holds `rcx`, a return | `rf-zero` naming `rcx` | a public step setting its whole clobber set clean |
| ZR12 | 5 | zero step shape | `mv-zero` on an `(l-slot)` | `pw-shape` | the location check skipped |
| ZP4 | 5 | zeroed and accepted | ZR8's six fixtures and ZR9's with their zero steps, emitted | accepted; `sub r32, r32` bytes at each leak step | the checker leaving the state unchanged at `mv-zero` |
| ZP5 | 5 | the grow stub | a live secret in `rbx` across an `alo` under `alloc-growing` and across a `bnw` | accepted | the grow-stub admission removed |
| ZP8 | 5 | the induction | a labelled def calling an unlabelled callee, then returning with no zero step | accepted | the call's clobber set marked dirty |
| ZP1 | 6 | across a call, kept | a hand `CvTab` row for `g` keeping `r12`, a member of L in `r12` across the call | accepted | O10's across-call refusal left whole; the leak-step check's kept admission removed (`rf-zero`) |
| ZR13 | 6 | across a call, saved | a member of L in `rbx` across a call to a `g` whose row saves `rbx` | `pw-secret` at the call | the kept clause admitting `saved` too |
| ZR14 | 6 | across a syscall, kept | a member of L in `rdi` across a hand-built `ti-sys 39` (`getpid`, no argument, so `rdi` carries none), and one in `r11` | the first accepted (`conv-linux-sys.kept`), the second `pw-secret` | V4 reading `conv-own`'s `kept` at `sys` |
| ZA2 | 7 | the allocator | the shipping allocator on every labelled fixture of ZP1 to ZP8 and ZE1 | accepted, refusals 0, zero steps counted and printed | a mutant allocator omitting its last zero step (`rf-zero`); one placing a member of L across a call in a saved register (refused) |
| ZD1 | 7 | the reasons | a def with 15 members of L live at one point; a def with one live across a call to a hand label; a labelled def under `rd-param` | `pk-refuse` text carrying `rf-pressure` with 15 and the free count, `rf-across` naming the callee, and `rf-discipline` | an allocator declining with `pw-decline` (the first two); the guard's `PlRef` carrying `pw-decline` (the third) |
| ZC1 | 7 | the census | a label map with an unlabelled def, a `reg`-only def and a def with a `mem` label | `(false, false)`, `(true, false)`, `(true, true)` | the census reading every rung as `reg` |
| ZE1 | 7 | executed zeroing | a hand labelled def taking a sentinel in `rdi`, computing on it, returning a constant; placed by the shipping allocator, checked, emitted; a raw caller reads the fourteen universe registers and `pushfq` at the return | exits 42 when no register holds the sentinel or the step's result and the status flags read `ZF PF` set, `OF SF AF CF` clear | `x-zr` returning nil (`rdi` keeps the sentinel, the flags keep `add`'s); ZB1's peephole mutant |
| ZR15 | 8 | continuation entry | a def with L non-empty whose continuation entry names two registers, a dirty-free path, then a return with no zero step | `rf-zero` | unnamed registers entering clean |
| ZR16 | 8 | a jump | a jump moving a member of L into an unlabelled entry parameter, and a `reg` member into a `mem` one | `rf-flow` each | V8's jump clause skipped |
| ZP6 | 8 | no new bytes | a def with L empty holding a continuation, through the packed walker | accepted, no `mv-zero` in its certificate, bytes equal to the sha256 recorded at step 8's base | unnamed registers entering dirty in every def |
| ZS1 | 9 | signal | `signal-probe.prog`, run | killed by `SIGSEGV`, the shell reading 139; the handler never entered | `nb-signal` writing `SA_RESTORER` (`0x04000000`) at offset 8 and the handler's address at 16: the handler runs and exits 42 |
| ZL1 | 10 | surface to L | a surface-labelled root compiled end to end; a labelled `Bytes` written without `mem` | the root's vreg in `secret` at its rung; the `Bytes` refused with `rf-boxed` and no bytes | the seat dropping the rung (every label `reg`, the `mem` case refused); the boxed check skipped |

- `no-mutant:` the zero steps are certificate data fixed per compile, and no run's input
  reaches them, so the zeroing's timing is independent of a secret (design §5c,
  COMPCERTCT20:1109); gated by construction and unproven (`records/author-calls.md:549`).
- `no-mutant:` A def with no label emits today's bytes: carried by every step's
  `C1 == C2` and by `E301`'s rows A1 and E, whose mutants are `E301`'s. This is the
  design's A1, so the table has no ZA1. ZP6 adds the continuation case with its own
  mutant.
- **Expected:** Phase 131 green with every Z row of the steps landed so far and every
  mutant on its predicted red set; Phase 98 green with ZT1's leg in row T; `E301`'s and
  `E334`'s rows otherwise unchanged; the suite's totals equal to step 0's plus the Z rows.
- **Done when:** Phase 131 reads every Z row through ZS1 green with each mutant on its
  predicted red set, ZT1 green in Phase 98, every build in §3 converged at `C1 == C2`,
  and ZL1 green once `K68` has built.

## 5. Residue and links

- **Deliberately unbuilt:**
  - The surface rung and its producer, V1 and ZL1 until `K68` builds: `crypto-primitives/K68`,
    behind `enforcement/N56` (`GS2`), `K66`, `KL1`, `KL2`. Until then L is empty on every
    compiled def and every row reads a hand-set label.
  - Per-callee records with a non-empty `kept`: `emitted-speed/X23`. Until it builds, a
    secret crosses a call only as a labelled argument or result, and a labelled kernel
    needs its calls inlined (`emitted-speed/X22`) or its secrets dead at each call.
  - Vector registers in `Loc`, every clobber set and the content state: `emitted-speed/X24`.
  - Hand-written typed blocks holding secrets, V4's first compiled reader:
    `lowering-and-emit/LE56`.
  - A profile's placement requirement, disabled core dumps and debugger attach, read from
    `sec-census`: `lowering-and-emit/LE58`, whose row the session widens (design §7).
  - The kernel's register copy at a syscall, an interrupt and the grow path at rung 2:
    `ownership-and-trust/O14`; the full hardware observer: `key-custody/KC95`.
  - A `mem` secret's cell after release: `E83`'s zeroed free and `key-custody/KC89`.
  - The flag clean set beyond `zr`: a key joins it only with its last flag writer cited to
    a pinned page; no row is owed until a labelled kernel measures the cost.
- **Owed research,** one `FD` row: the Linux x86-64 refusal of a handler without
  `SA_RESTORER` and the forced `SIGSEGV` (`arch/x86/kernel/signal_64.c`, unpinned; ZS1
  measures it meanwhile); whether an x86 zero idiom overwrites the physical register or
  renames it; which register notes a core dump writes; what `ptrace` and
  `/proc/<pid>/syscall` read of a stopped thread; what `PR_SET_DUMPABLE` set to zero
  closes. The design's owed pin of the SDM's SUB and XOR flag statements is already held:
  X86SUB:219 and X86XOR:218, pinned under FD-129 (`records/findings.md:4285`, `:4314`).
- **For the session:** design V5's flag sentence could read "the flags a step defines in
  full become clean" (§2); a `revisit` is optional and nothing here waits on it. The
  attack-position shard and the five [[bug-classes]] entries stay owed (design §7).
  Design `:542` places the gate in Phase 98 and this SPEC in Phase 131 (§2); the design
  can follow at its next touch. Phase 129 is claimed by both `E334`'s and `E332`'s SPECs;
  each re-greps at its step 0, and the second to land moves. `E319`'s step 6 carries the
  entry clause if it lands between this element's steps 5 and 8 (step 0); its SPEC does
  not say so yet, a trigger for a `revisit` of it. The promotion lock that step 0 follows
  is stated only in the agent tier's queue; no human-tier document holds it.
- **Follow-on:** `E301` (`emitted-speed/X19`) supplies every file steps 1 to 8 extend;
  `E334` (`lowering-and-emit/LE54`) supplies `kept` for step 6; `E319`
  (`lowering-and-emit/LE52`) the entries for step 8; `E330` (`lowering-and-emit/LE51`)
  moves every `tal` path and writes `lower.md` first.
- **Related:** [[arcs/parts/lowering-and-emit-LE55]], [[arcs/lowering-and-emit-arc]],
  [[arcs/emitted-speed-arc]], [[arcs/crypto-primitives-arc]],
  [[decisions/decision-register-schema]], [[banks/attack-position]], [[banks/memory]],
  [[banks/custody]], [[working-discipline]]; `E264`, `E265`, `E301`, `E319`, `E330`,
  `E334`; `records/author-calls.md:769`, `:776`, `:777`, `:778`, `:782`; FD-129, FD-190,
  FD-191, FD-202.

## 6. SPEC audit, 2026-11-18

`pipeline-audit` at SPEC level, at `b9553cad`. **Verdict: PASS**, with sixteen FIXes and
no FLAG. Gated against design §5a to §6 and its audit (§8), `E301`'s, `E334`'s, `E319`'s
and `E330`'s SPECs, FD-129's pins and `records/author-calls.md:776`'s full scope.

**`:776`'s paths, each with a step and a row.** Spill: O10 (`E301`), V2 at step 3 (ZR1,
ZP3), V8's unlabelled spill (ZR2 d). Call: step 4 (ZR4, ZR5, ZP2), step 6 (ZP1, ZR13,
ZR14). Return: step 4 (ZR6), step 5 (ZR8). Continuation: step 8 (ZR15, ZR16, ZP6). Fork
refusal: step 4 (ZR7). Grow stub: step 5 (ZP5, ZR8's `alo` and `bnw`), O10's pushed set
(`E301`'s K19 c). Signal: step 9 (ZS1). The zero step: steps 2 and 7 (ZB1, ZT1, ZP4, ZA2,
ZE1). Label closure V8: steps 3, 4 and 8 (ZR2, ZR3, ZR6 a, ZR16). Every `RfWhy` arm has a
row: `rf-discipline` had none until FIX 11. The design's R1 to R10, P1 to P6, E1 and L1
each map to a Z row; its A1 is the `no-mutant:` line.

**V5's narrowing holds.** X86SUB:219 and X86XOR:218 say what §2 quotes, on the pages
pinned under FD-129. Cleaning the flags only at `zr` and keeping their state at every
other step is a conservative reading of the design's transfer, sound by the same
superset argument the register half uses; it costs one `zr` per leak step in a labelled
def whose flags are dirty. `E334`'s SPEC models no flags and adds no Mach key, so the two
meet only at the clobber table, where each appends a row.

**Prior art.** FD-202 (Jasmin's zeroization, CompCert's validator) as §2 states. The gate
home follows `E288`, `E84` and `E276`. No new query was run.

FIXes:

1. §2: the gate moved from `E301`'s Phase 98 to Phase 131 of its own, on `E288`'s and
   `E308`'s precedent and `E334`'s for the same checker; ZT1 stays in row T, which
   enumerates the key list. Reported as a departure from design `:542`.
2. §2: `E334`'s phase names A0, A1, E1, E2, J1 to J10, K1, P1 to P8, PJ2, PJ10, where it
   read P1 to P7.
3. §2: `and` and `imul` were said to leave a flag undefined on no pin; now `xor` and
   `shl`, with X86SHIFT:551 quoted.
4. §2: the order's refinement of design `:584` reported.
5. Step 0: `E334`'s SPEC read `draft`; it is `audited`.
6. Step 0: `E330` was "queued behind `E269`, `E271`, `E270`"; the first two built
   2026-11-18.
7. Step 0: step 9 waited on `E301` step 1, whose generator lands at its step 4 and is
   itself `prog/zero-subject.chiral`'s pattern; step 9 now lands any time.
8. Step 0: buildability stated per step, and the one interval named, `E319` step 6
   between steps 5 and 8, with the entry clause it must carry.
9. Step 0 and §4: ZP6's sha256 was recorded at step 0, before any continuation can
   exist; now at step 8's base, with no `mv-zero` in its certificate added.
10. Step 6: O10's kept admission had no twin in step 5's leak-step check, which would
    have refused ZP1 with `rf-zero`; the admission added, with a second ZP1 mutant.
11. §4 ZD1: `rf-discipline` had no row; a labelled def under `rd-param` added.
12. §4: "reddens exactly its row" was false for shared mutants (`x-zr` nil reaches ZB1,
    ZP4 and ZE1; the ZR8 return mutant reaches ZR9, ZR11, ZR15); red sets listed. "MZ"
    named no mutant and is gone.
13. §4: ZR13, ZR14 and ZR7 c read "refused" with no arm; now `pw-secret`. ZR7 c's mutant
    is `E301`'s MC17 edit run in this phase.
14. §4 ZR14: a secret in `rdi` across `ti-sys 0` collides with the syscall's first
    argument; the fixture is `getpid`, which takes none.
15. Step 9: the handler's address has no `TInstr` route (`emit-core.chiral:175` reaches
    `lea` from `ti-lit` alone); the splice is stated, or the step stops.
16. §3: the checker's growth was about 165; the steps sum to about 185. Phase 131's
    scaffolding adds about 60 of gate.

**Next step:** `E336` waits on `E301` step 4 and `E330` for steps 1 to 8; step 9 can be
implemented now.

⚑ *2026-11-18, the session: Phase 130 was claimed by `E199`'s and `E332`'s SPECs as well, so this gate takes Phase 131, free in `run-tests.sh` and every SPEC and design at `2b56a864` (the first-free rule, `records/author-calls.md:73`). `E332` moved from 129 to 130 at its audit, so §5's note on a shared 129 is stale.*
