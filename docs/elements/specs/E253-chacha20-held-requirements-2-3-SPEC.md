---
element: E253
slug: chacha20-held-requirements-2-3
title: "**ChaCha20 held to requirements 2 and 3: entry points take a 32-byte key, a 12-byte nonce and a counter in [0, 2^32), refuse a stream that …"
design: arcs/parts/crypto-primitives-K57.md
status: audited
updated: 2026-11-22
---

# E253 SPEC: **ChaCha20 held to requirements 2 and 3: entry points take a 32-byte key, a 12-byte nonce and a counter in [0, 2^32), refuse a stream that …

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/crypto-primitives-K57.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

**R1 settled at (ii), `records/crypto-primitives.md:706-714` (CP-76).** Step 1
carries the AEAD's three call sites in its own commit: `pl-otk` takes the records
and applies `cha-block0`, and `aead-seal` and `aead-open` keep their `Bytes`
types, parse where `cc-args-ok` stood and read `cx-ok` and `cx-wrap`. The
signatures and the move onto `E246`'s record stay `K58`'s (`records/author-calls.md:714`).
The counter rule of `docs/arcs/parts/crypto-primitives-K57.md` §8 (CP-93) is §6.
⚑ *Superseded 2026-11-22 (CP-94): "Blocked on one refusal, §2 row R1. Step 1, the entry retype, cannot land as the design costs it: `lib/crypto/poly1305.chiral` applies `chacha-block`, `chacha-xor` and `cc-args-ok` on `Bytes`, and the design gives those call sites to `crypto-primitives/K58`, landing after this element (`docs/arcs/parts/crypto-primitives-K57.md:264`, `records/author-calls.md:714`). The rest of this file is written so that the SPEC audit can run once the revisit §2 names has settled that one clause."*

## 1. Deliverable

- **After this runs:** `lib/crypto/chacha.chiral`'s two entries take a
  `ChaKey` and a `ChaNonce`, records made by `cha-key-of` and `cha-nonce-of`
  from exactly 32 and 12 bytes, and a counter typed
  `(refine I64 (>= 1) (< 4294967296))`, with block 0 one total def, `cha-block0 (-> ChaKey ChaNonce Bytes)` (§6). ⚑ *was `(refine I64 (>= 0) (< 4294967296))`, no `cha-block0`; CP-94, 2026-11-22.* `chacha-xor` answers a sum,
  `cx-ok` with the output or `cx-wrap` when a block's counter would pass
  2^32 − 1, and no entry takes a round count. The words are `Bits 32`:
  constants by `(trunc 32 (i64->bits N))`, the counter by
  `(trunc 32 (i64->bits ctr))`, `rotl` at 16, 12, 8 and 7, wrapping `add`,
  eleven guarded `load-le 32` reads in `block-init` and sixteen `store-le`
  writes in `st-bytes`, with `cc-u32`, `add32` and `rotl32` gone and `St`
  renamed `ChaSt`. Phase 54, a native judge, reproduces RFC 8439's twelve
  ChaCha20 rows read in place, libsodium's vector at counter 0xfeffffff, five
  OpenSSL-minted blocks, the quarter round's inverse law and the counter law,
  shows a forged short key or nonce ending through `E176`'s routine, pins the
  block's allocation at 5,776 B, and turns red under every mutant in §4.
- **Chosen shape:** Shape A, the design's call
  (`docs/arcs/parts/crypto-primitives-K57.md:300-310`): the typed entry and the
  native gate in one element, the internals' export a named limit under
  `records/author-calls.md:708` (a) until `enforcement/N54`, and block 0's reach a named limit until the follow-on step after `enforcement/N91` (§6). The words move at
  `Bits 32` rides here (`K57.md:380-472`, CP-70). No second form
  (`docs/decisions/decision-chacha20-second-form.md`).
- **Non-goals:** the AEAD's signatures and its move onto `E246`'s one-time-key
  record (`crypto-primitives/K58`, `records/author-calls.md:714`); hiding
  `rounds`, `dround`, `block-init` and the constructors (`enforcement/N54`), and the core module's importer list until `N53`, `N54` and `N91` are built (§6, the follow-on step);
  the keystream's index (`E214`); constant time (`crypto-primitives/K54`);
  the per-block allocation's zero (`emitted-speed/X1` to `X3`,
  `memory-discipline/M4` and `M8`); a word-wise stream xor (`M4`, `M8`); the
  inverse quarter round as a `lib/evidence/` module (`crypto-primitives/K72`
  names no ChaCha20 step); phase 31's Poly1305 and AEAD rows
  (`enforcement/N39`, `crypto-primitives/K56`, `K58`).

## 2. What the code forces

Read 2026-10-15 at `f564afb9` against the live files and the audited SPECs of
`E245`, `E247`, `E248` and `E250`. No probe was built; the shapes below rest on
the kernel's text, and §4 names each claim a step's first run measures.

| # | target | the design assumed | the file admits | verdict |
|---|---|---|---|---|
| R1 | `lib/crypto/poly1305.chiral:209-210` (`pl-otk`), `:217-225` (`aead-seal`), `:245-259` (`aead-open`) | the three chacha calls and the signatures at `:217`, `:245` are `K58`'s edit, landing after this element and `E246`, "no cost here" (`K57.md:264`) | each applies `chacha-block` or `chacha-xor` to `Bytes` and an `I64` counter, and `:219` and `:247` apply `cc-args-ok`. Once step 1 retypes the entries and removes `cc-args-ok`, `crypto/poly1305` fails to load (`type mismatch`, `unknown name`), and phase 31's G3 to G6 go red with it | **constrains**, settled (ii) by CP-76 (`records/crypto-primitives.md:706-714`): step 1 edits the three bodies, `pl-otk` onto `cha-block0` (§6). ⚑ *was "**refuses** the landing as costed. §3 step 1 holds until the revisit below"; CP-94, 2026-11-22* |
| R2 | the entries `chacha-block` (`chacha.chiral:150-155`) and `chacha-xor` (`:195-197`) | typed key, nonce and counter (p5, p6, p7, p9, p10, `K57.md:146-149`) | `t-refine` is a kernel type (`lib/typing/kernel.chiral:33`, `:699`), written `(refine I64 (>= 0) (< n))` as `lib/crypto/keccak-p.chiral:31` writes it; a refined value forgets to its base at `I64` (`kernel.chiral:815-817`) (⚑ *audit 2026-11-22: the kernel moved; the value form is now `lib/typing/kernel.chiral:34`, its evaluation `:795-797`, the forgetting arm `:1033-1035`*) | agrees |
| R3 | the stream's refusal, per block or as `ctr + ⌈len/64⌉ ≤ 2^32` (`K57.md:240-247`, "the SPEC picks") | either form | a guard proves a refinement only when the case scrutinee is one comparison of a variable with a variable or a literal (`kernel.chiral:1457-1467`): `M32` is a global and narrows nothing, and an `and` narrows nothing | constrains: the per-block form, two nested cases on `(<=i 1 n)` and `(<i n 4294967296)`, each with its literal (⚑ *the first guard was `(<=i 0 n)`; the counter has no value 0, `docs/arcs/parts/crypto-primitives-K57.md` §8 item 2, probe 12 exit 8 and its control at 1 exit 1, re-run 2026-11-22. The guard rule now sits at `lib/typing/kernel.chiral:1931-1999` (`oper-of` to `narrow-branch`); `:1457-1467` is `con-check` since 2026-11-18; CP-94*), discharging `chacha-block`'s counter at the call. It is the form the catalog's mutants name (the bound off by one, the test dropped, the step wrapped) and needs no division. The test cannot be dropped and still load, which pushes the wrap refusal into the type |
| R4 | `block-init`'s counter | refined, as the entries' | `entails` reads inclusive integer intervals (`lib/typing/refine.chiral:13-18`, `:93-104`), so a wider entry bound cannot prove a narrower one below it | constrains: `block-init` takes a plain `I64`, an internal under `:708` (a), and its `trunc` keeps bits 0 to 31. The entries alone carry the refinement, so the mutant widening the block entry's bound loads and is convicted by its row (§4, M-CTRW) |
| R5 | `cx-blocks`' recursion (`chacha.chiral:182-190`) | unchanged in form | it recurses under `(<i base (blen msg))` with `(+ base 64)`, the symbolic-bound shape the numeric measure proves (`:166-167`) | constrains: the per-block test sits inside the same def and no step helper is split out, so no mutual recursion reaches the totality check |
| R6 | the one-line mutant rule (`tools/test/gate-judge.sh:46-51`: a needle matching one line, its first occurrence replaced) | `block-init`'s eleven reads at literal offsets (`K57.md:400-403`) | the `cc-u32` mutant must change all eleven reads, which span six lines | constrains: one read def, `cha-w (-> Bytes I64 (Bits 32))`, `(lam (bs i) (load-le 32 bs i))`, on one line, which `block-init` applies at the eleven literal offsets. E250's guard runs per call as it would per inline site, so the guard's cost by form (`K57.md:425-435`) is unchanged and the call replaces `cc-u32`'s call. `chacha-xor` is laid on one line, so the entry mutants are one edit each |
| R7 | the type-surface mutants (an entry taking a round count, the key typed `Bytes`, the counter bound widened) | convicted by negative compile rows (`K57.md:251-254`) | `cx-blocks` applies `chacha-block`, so a one-line edit to `chacha-block`'s arity or key type breaks the module's own load, and every row then reads that refusal | constrains: the arity and key-type mutants sit on `chacha-xor`, which no def of the module applies, so the module loads under each and the compile rows convict it. The bound mutant sits on `chacha-block`, whose callers prove the narrower bound. ⚑ *2026-11-22, CP-94: the counter-0 mutants sit the same way: M-ZERO widens `chacha-xor`'s floor to 0 and loads, since no def applies `chacha-xor`; M-ZERO-B widens `chacha-block`'s and loads, since `cx-blocks` proves the narrower floor (§6)* |
| R8 | `St` (`chacha.chiral:66`) | renamed `ChaSt`, constructor `cha-st`, with the words move (`K57.md:417-424`) | `St`/`st` is also declared at `lib/lowering/upper/lower.chiral:124` and `prog/demo/tomodachi.chiral:47` (PRB-121); `ChaSt`, `cha-st`, `ChaKey`, `cha-key`, `ChaNonce`, `cha-nonce`, `kr-ok`, `kr-len`, `nr-ok`, `nr-len`, `cx-ok`, `cx-wrap` and `cha-w` match nothing under `lib/`, `prog/` or `tools/` (grep, 2026-10-15) | agrees. The rename waits on nothing, so it moves to step 1, beside the retype of every def that names the state |
| R9 | `M32` (`chacha.chiral:22`) | kept for the counter bound and Poly1305 (`K57.md:386-387`) | Poly1305 imports it (`poly1305.chiral:21`, `:170-179`, `:190`); the counter bound is written as a literal (R3) | agrees: `M32` stays for Poly1305 alone |
| R10 | the words (`K57.md:384-416`) | `(Bits 32)` fields, `add`, `bxor`, `rotl` at literals, `trunc` over `i64->bits`, `load-le 32`, `store-le` | E245's C3, C4, C7, C8 and C10 (`docs/elements/specs/E245-spelled-width-family-bits-n-SPEC.md:156-163`), its R7 refusing `rotl32` over its parameter (`:177`), E247 step 3 admitting 32 and `trunc 64 32`, E250 §1 (`docs/elements/specs/E250-byte-order-at-every-load-SPEC.md:16-29`) | agrees |
| R11 | the pin rows read in place (`K57.md:248-262`) | `E248`'s `pin-open` and its parsers | built: `pin-dump` reads RFC hexdumps (`lib/evidence/pin-text.chiral:294-321`), `pin-colon` a colon run that is a line's last word (`:326-347`), `pin-hex` a hex string (`:157`). `pin-colon` refuses `RFC8439:528-529`, one run across two lines with a trailing colon, and `:533` and `:655`, in parentheses with a period. No parser reads `RFC8439:307-310`'s `a = 0x…` lines or `:352-355`'s starred state rows (⚑ *audit 2026-11-22: the input state is `RFC8439:353-356`, the starred output `RFC8439:364-367`*). No hexdump in `RFC8439:500-1980` crosses a page break (awk over the pin, 2026-10-15). `pin-open` is `E248` step 4 (`docs/elements/specs/E248-pin-reader-sha-256-that-SPEC.md:211-221`), unbuilt | constrains: the fixture reads those fields by its own normalizer, the hex digits after `=` or between quotes kept and handed to `pin-hex`, and a word as `pin-hex` of its eight digits combined most significant first on `I64` by `*` and `+`. The judge compares the expected side by its own normalization of the span, E248's render-law form (`E248 SPEC:117-122`). No `E248` edit is owed |
| R12 | the mutants' build | a fixture over a scratch `lib/` with one edit (`K57.md:262`, E205 SPEC `:130-136`) | `crypto/chacha` is outside the compiler's closure (`tools/test/crypto.sh:51-61`), so a mutant edits the module and the tracked `bin/chirality-bin` compiles each fixture, its blob resolved over the mutant's `JB_LIB` (`judge_blob`, `tools/test/judge.sh:35-39`) | agrees: no compiler mutant. Every step's build is the cycle, `C1 == C2` |
| R13 | phase 31 (`tools/test/run-tests.sh:367`, `tools/test/crypto.sh`) | `enforcement/N39` keeps phase 31's G1, G2 and M1 (`K57.md:173`); M1's needle follows (`K57.md:470-472`) | one gate per module: `crypto-primitives/K16`'s Shape A forbids a second gate over a module and its mutants split across two phases (`docs/arcs/parts/crypto-primitives-K16.md:183-186`), the form `E205` took (E205 SPEC `:134`) | constrains: phase 54 is the gate over `crypto/chacha`. Phase 31's slice 1 (its fixture's ChaCha20 half, G1, G2 and M1, `crypto.sh:26-33`, `:94-138`, `:268-311`) follows the types at step 1 and leaves `crypto.sh` at step 2, in the commit whose rows read §2.3.2 and §2.4.2 in place and hold M-ROT. It cannot leave earlier: §2.3.2 and §2.4.2 would run nowhere until `pin-open` lands. Phase 31 keeps slice 2, Poly1305 and the AEAD |
| R14 | phase number | a new phase | `run_phase` lines read up to 46 and 50 (`run-tests.sh:367-402`, 46 uncommitted); 47 to 49 are claimed by `E245`, `E244`, `E247`, 51 by `E250`, 52 by `E251` (its SPEC `:61`), 53 by `E252` (its SPEC `:157`) | 54, the first number unclaimed in `run-tests.sh`, `docs/`, `records/` and `.planning/` (grep, 2026-10-15) |
| R15 | the bench (`tools/bench/crypto-kernel.sh:38-50`, `:78-107`, `:171-180`) | follows (`K57.md:263`) | it applies `chacha-block`, `block-init`, `rounds`, `st-add` and `chacha-xor`, destructures `St`, and copies `qround`'s body with `add32` and `rotl32` | constrains: it follows at step 1 (types, `ChaSt`) and at step 3 (its `qround` copy written at `Bits 32`). It is no gate |

**R1, the refusal, settled at (ii) by CP-76** (`records/crypto-primitives.md:706-714`; ⚑ *was "and the revisit it implies"*). The design artifact is
`docs/arcs/parts/crypto-primitives-K57.md`, §4 Shape A Costs (`:264`); the
trigger is this SPEC's §2 R1. The live AEAD applies the entries step 1 changes,
so step 1 cannot land without an edit to `lib/crypto/poly1305.chiral`, and
`records/author-calls.md:714` (a) gives the AEAD's move onto the typed key and
nonce to `K58`, "landing after both" `K55` and `K57`. Three resolutions; CP-76
took (ii) (⚑ *was "none taken here"*):

- **(i) one commit with `K58`'s part 5.** Step 1 waits on `K58`'s SPEC and
  lands beside its part 5. `K58` lands after `E246`, whose record waits on
  `enforcement/N54` (`records/author-calls.md:704`, GAP-28), so the typed
  entry waits on GAP-28, the wait `:708` (a) declined for this row ("the
  defects are live and their fix needs nothing GAP-28 owes", `K57.md:346-347`).
- **(ii) a body follow in step 1, chosen.** `pl-otk` takes the records (and, under §6, applies `cha-block0`), and
  `aead-seal` and `aead-open` keep their `Bytes` signatures and replace each
  `cc-args-ok` test by the two parses, a refused parse giving the same
  `cc-empty` or `op-bad` as today and `cx-wrap` the same as a short stream, so
  phase 31's G4 to G6 read as before. About 20 lines. `K58`'s part 5 then moves
  the signatures onto the records and `E246`'s receiver, its own subject under
  `:714`. This reads `:714` as ruling the AEAD's entries and one-time key, and
  `K58`'s own Q7 counts the three call sites in its part 5
  (`docs/arcs/parts/crypto-primitives-K58.md:543`), so the reading is the
  revisit's to test. ⚑ *Tested by CP-76: `:714`'s subject is the AEAD's move and its ownership and it names no call site; its order lands `K57` first with the AEAD calling its entries; no author call, the veto the author's.*
- **(iii) the `Bytes` entries kept beside the typed ones until `K58`.** A
  stand-in: requirement 2's entries would not be the only entries.

**Settled:** (ii), since it keeps the AEAD's behaviour, takes no
signature `K58` owns, and keeps the typed entry off GAP-28's wait. ⚑ *was "The session's lean"; CP-76 chose (ii) and refused (iii) as a stand-in (`records/crypto-primitives.md:706-714`; ⚑ audit 2026-11-22: a citation into `.planning/protocol/reconcile.md` was dropped here, the agent tier).*

**Prior art.** libsodium's IETF entry types the counter as `uint32_t ic`
(`SODIUMCHACHA20REF:286-289`) and the key and nonce as buffers of a fixed
constant size, unchecked (`SODIUMCHACHA20:109-110`); its reference block loop
adds one to word 12 and carries into word 13 (`SODIUMCHACHA20REF:182-185`), the
64-bit-counter layout, which under the IETF nonce is a nonce word. Whether its
public wrapper refuses a wrapping IETF stream is in a file this tree has not
pinned: owed research. libsodium tests by fixed outputs and keeps no second
implementation (`SODIUMCHACHA20:106-125`); Wycheproof by fixed AEAD vectors at
counters below 10 (`WYCHEPROOFCCP:2-4`); HACL\* by proof against a derived
specification (FD-49, `records/findings.md:1074`), and it names the byte order
in every word conversion (FD-141, `:4553`; FD-135, `:4431`). The out-of-line
bounds routine is FD-137 (`:4473`), and the 32-bit zero extension FD-129
(`:4285`). FD-104 (`:3796`) places 8 rounds just past and 12 well past the
attacked depth, the M-R8 and M-R12 members. RFC8439:1210 fixes K_LEN at 32.
Queried 2026-10-15 in `records/findings.md`: `SODIUMCHACHA20` 0 lines,
`wycheproof` 0 (case-blind), `libsodium` 2 (FD-88's constant-time survey,
neither on ChaCha20's counter). Owed, unchanged from the design: one `FD` row
for `SODIUMCHACHA20`, `SODIUMCHACHA20EXP`, `SODIUMCHACHA20REF` and
`WYCHEPROOFCCP`, and the libsodium wrapper's refusal. No step rests on either.

- **Constraints carried into §3:** the per-block guard as two literal
  comparisons inside `cx-blocks` (R3, R5); `block-init`'s counter a plain
  `I64` (R4); `cha-w` and the one-line `chacha-xor` (R6, R7); the rename at
  step 1 (R8); the fixture's own field normalizer (R11); module mutants over
  `JB_LIB`, `C1 == C2` (R12); phase 31's slice 1 retired at step 2 (R13);
  phase 54 (R14).
- **Refusals:** none open. R1 is settled at (ii) by CP-76, so step 1 carries the
  three `poly1305.chiral` bodies and this SPEC reads `status: draft`. Steps 2 and
  3 move only as step 1's order does.
  ⚑ *was "R1. The revisit of `docs/arcs/parts/crypto-primitives-K57.md` against this SPEC's §2 R1 settles step 1's `poly1305.chiral` clause, and reaches `records/author-calls.md:714`'s scope; until it does this SPEC reads `status: blocked`."; CP-94, 2026-11-22. The counter-0 confinement is R16, §6.*

## 3. Change plan (ordered, commit-sized)

Every step edits `lib/` or `prog/`, so each owes the build rule
(`docs/definitions/working-discipline.md:15-72`): build-new from the blob, the
suite, promote, a non-empty check before every `cmp`, `(ulimit -s unlimited; …)`
on every build, a stop at `C4`. No compiler def imports `crypto/chacha` or
`crypto/poly1305`, so each cycle is expected at `C1 == C2`. Each step's rows and
mutants land in its commit, each mutant measured and its red set pinned there.

**Waits and order.** Steps 1, 2, 3, earliest-buildable first. **The entry
retype builds before `Bits` lands.**

- **Step 1** waits on no build: `E208`'s floor is built
  (`docs/elements/catalog.md:657`) and `E248` step 1's parsers are not read
  yet. R1 is settled at (ii), so no revisit holds it; it lands first in the
  order of §6, before `E246` steps 4 and 5. ⚑ *was "It is held by R1's revisit alone. Under resolution (i) it moves behind `K58`'s part 5 and `E246`, and steps 2 and 3 move behind it."; CP-94. Step 4, the follow-on after `N53`, `N54` and `N91`, is §6.*
- **Step 2** waits on step 1 and on `E248` step 4, `pin-open`
  (`E248 SPEC:211`), and through `E248` steps 2 and 3 on `E245` steps 1 to 4
  and `E247` steps 1 to 3. Row V14 also waits on the pin file for the five
  minted blocks (§5), and lands in step 2's commit only once that pin is
  committed; until then step 2 lands without V14, and M-SWAP67, red at V14
  alone, lands with it.
- **Step 3** waits on step 2; on `E245` steps 1 to 4 in its order
  (`E245 SPEC:214-215`), steps 2a to 2d among them, so every `I64` bitwise
  operation left in the module is `bandi`, `bori`, `bxori`, `shli`, `shri` or
  `sari`; on `E247` steps 1 to 3 (width 32 admitted, `trunc 64 32`); and on
  `E250` steps 1 to 3, step 2 through `E248` step 4, step 3 through `E176`'s
  fail routine as a commit of its own and `E176`'s SPEC fixing the naming form
  (`E250 SPEC:144-155`). No load lowers before its guard, so the words move
  lands whole, with no interim read through `cc-u32` at `Bits 32`.

`E245` step 2b renames the module's `I64` applications in place
(`E245 SPEC:679-706`). Whichever of it and step 1 lands second spells the
`I64` operations as the tree then holds them, and the mutant needles of
phase 54 that name `band`, `bor`, `bxor`, `shl` or `shr` move with step 2b as
`crypto.sh:293` and `:298` do (§5, owed).

### Step 1: the typed entry, the refusal sum, `ChaSt`, `cha-block0`, and phase 54. R1 settled (ii) ⚑ *was "Held by R1"*
- **Target:** `lib/crypto/chacha.chiral`: new `ChaKey`, `ChaNonce`,
  `ChaKeyR`, `ChaNonceR`, `ChaXorR`, `cha-key-of`, `cha-nonce-of`; `St` to
  `ChaSt`, `st` to `cha-st` in `:66-69`, `dround` (`:83-96`), `rounds`
  (`:100-104`), `block-init` (`:114-122`), `st-add` (`:125-134`), `st-bytes`
  (`:137-146`); `chacha-block` (`:150-155`), `cx-blocks` (`:182-190`),
  `chacha-xor` (`:195-197`); new `cha-run` and `cha-block0` (§6); `cc-args-ok` (`:56-59`) removed; the header
  (`:1-13`). `lib/crypto/poly1305.chiral` under R1's resolution (ii):
  `pl-otk` (`:209-210`), `aead-seal` (`:217-225`), `aead-open` (`:245-259`).
  `tools/test/crypto.sh`: the slice-1 fixture's two applications
  (`:137-138`) and its key and nonce defs. `tools/bench/crypto-kernel.sh`.
  New: `tools/test/chacha20.sh`, `prog/gate-chacha20.chiral`, fixtures under
  `tools/test/samples/e253/`. `tools/test/run-tests.sh`: the line
  `run_phase 54 "ChaCha20's typed entry and its native gate (E253)"   chacha20.sh`
  after the highest phase line present.
- **Change:**
  - `(data ChaKey () (cha-key (kb Bytes)))`,
    `(data ChaNonce () (cha-nonce (nb Bytes)))`,
    `(data ChaKeyR () (kr-ok (k ChaKey)) (kr-len (got I64)))`,
    `(data ChaNonceR () (nr-ok (n ChaNonce)) (nr-len (got I64)))`,
    `(data ChaXorR () (cx-ok (out Bytes)) (cx-wrap))`.
  - `cha-key-of (-> Bytes ChaKeyR)` is `(lam (b) (case (=i (blen b) 32) (true (kr-ok (cha-key b))) (false (kr-len (blen b)))))`,
    and `cha-nonce-of` the same at 12 with `nr-ok`, `nr-len`. Each test
    `(=i (blen b) 32)` and `(=i (blen b) 12)` sits once in the file.
  - `block-init (-> ChaKey ChaNonce I64 ChaSt)` opens the two records by
    `case` and reads through `cc-u32` as today, the counter word
    `(band ctr M32)` (R4).
  - `chacha-block (-> ChaKey ChaNonce (refine I64 (>= 1) (< 4294967296)) Bytes)`,
    `(lam (key nonce ctr) (cha-run (block-init key nonce ctr)))`, with `cha-run` and `cha-block0` as §6 writes them,
    the run-time test gone. `(rounds s0 10)` (in `cha-run`), `(>= 1) (< 4294967296)) Bytes)` and `(< 4294967296)) Bytes)`
    each sit once in the file. ⚑ *was `(>= 0)` and the body `(let ((s0 (block-init key nonce ctr))) (st-bytes (st-add s0 (rounds s0 10))))`; CP-94.*
  - `cx-blocks (-> ChaKey ChaNonce I64 Bytes I64 Bytes ChaXorR)` keeps its walk
    and, for a block to make, cases `(<=i 1 n)` (⚑ *was `(<=i 0 n)`; CP-94*) then `(<i n 4294967296)`, each
    false arm `(cx-wrap)`, the true arm applying `chacha-block` at `n` and
    recursing at `(+ n 1)`; the end is `(cx-ok acc)`. `(<i n 4294967296)` and
    `(+ n 1)` each sit once in the file (R3, R5).
  - `chacha-xor`, on one line:
    `(def chacha-xor (-> ChaKey ChaNonce (refine I64 (>= 1) (< 4294967296)) Bytes ChaXorR) (lam (key nonce ctr msg) (cx-blocks key nonce ctr msg 0 cc-empty)))`. ⚑ *was `(>= 0)`; CP-94.*
  - The header states the typed contract, step 1's form: a key and a nonce
    are made by the two parses from exactly 32 and 12 bytes, any other length
    is the parse's `kr-len` or `nr-len`; a counter outside `[1, 2^32)` does not
    load (⚑ *was `[0, 2^32)`; CP-94*); `chacha-xor` answers `cx-wrap` where a block's counter would pass
    2^32 − 1 and never reaches block 0, which keys Poly1305; block 0 is `cha-block0` alone, and the window in which any importer reaches it is stated with its end (§6, step 1's header); no entry takes a
    round count; until `enforcement/N54` an importer can build a record around
    a short buffer and call `block-init` or `chacha-block` on it
    (`records/author-calls.md:708` (a)), and such a call reads through
    `cc-u32`, whose bytes past the end read 0, so it reads no byte past the
    buffer and its keystream is wrong by contract. (⚑ *audit 2026-11-22: a window with its end. It is today's class, since `block-init` is exported on `Bytes` and reads through `cc-u32` now (`lib/crypto/chacha.chiral:113-122`); step 1 lets `chacha-block` reach it through a forged record. It ends at step 3, where the same call ends through `E176`'s fail routine, rows F1 and F2, never a silent short read; it becomes a load refusal at `enforcement/N54`. No row pins the zero fill before step 3.*)
  - `poly1305.chiral`, resolution (ii): `pl-otk (-> ChaKey ChaNonce Bytes)` is `(lam (key nonce) (bslice (cha-block0 key nonce) 0 32))`, since `chacha-block` at 0 no longer loads (§6);
    `aead-seal` and `aead-open` keep their types, parse `key` and `nonce` where
    `cc-args-ok` stood, and read `cx-ok` and `cx-wrap` where they compared
    lengths. Every refusal returns what it returns today.
  - `crypto.sh`'s slice-1 fixture parses its key and nonce and reads `cx-ok`;
    G1, G2 and M1 keep their rows and needle. The bench follows the types and
    `ChaSt`.
  - Phase 54's front end, judge and fixtures, §4's form, with step 1's rows.
- **Gate rows:** A1, N1, N2, N3, N4, P1, S1, S2, L1, L2, AL. **Mutants:** M-ROT,
  M-R8, M-R12, M-FF, M-BOUND, M-CTRTEST, M-KEY31, M-NONCE11, M-NR, M-KTY,
  M-CTRW, M-CUT16, M-BIT31, M-STEP8, M-ZERO, M-ZERO-B, M-WALK0, M-ZLIT, each at its step-1 needle (§4, §6; ⚑ *N4 and the last four joined 2026-11-22, CP-94*). Phase 31
  reads as before.
- **Build:** the cycle, `C1 == C2`.
- **Size:** M: about 45 module lines changed or added, about 20 in
  `poly1305.chiral`, 10 in `crypto.sh`, 15 in the bench; the gate's first
  about 300 (judge 180, fixtures 90, front end 60), on `E252`'s and K56's
  scale (`docs/arcs/parts/crypto-primitives-K56.md:369-375`).

### Step 2: the pin rows, and phase 31's slice 1 retired. Waits on `E248` step 4
- **Target:** phase 54's judge, front end and fixtures; `tools/test/crypto.sh`.
- **Change:**
  - The fixtures read each row's inputs from its pin through
    `evidence/pin-text`, `pin-dump` for a hexdump, the normalizer of §2 R11
    for the rest; the judge opens each pin with `pin-open` and the digest
    carried in its `.meta` and reads the expected side itself (§4,
    *Instruments*).
  - `crypto.sh` drops slice 1: the fixture's ChaCha20 half, G1, G2, M1, their
    vectors (`:248-266`) and their header lines (`:2-3`, `:11-33`), leaving
    slice 2, G3 to G6 and M2. The `run_phase 31` line keeps its number, and its
    title becomes Poly1305 and the AEAD alone, `N1` slice 2.
- **Gate rows:** V1 to V13; V14 once its pin is committed. **Mutants:** M-DIAG,
  M-C0; M-SWAP67 with V14. Every step-1 mutant re-measured over the new rows
  and re-pinned.
- **Build:** the cycle, `C1 == C2`.
- **Size:** M, about 200 judge and fixture lines; about 150 lines leave
  `crypto.sh`.

### Step 3: the words at `Bits 32`, and the forged-record rows. Waits on `E250` step 3
- **Target:** `lib/crypto/chacha.chiral`: `add32` (`:24`), `rotl32`
  (`:28-29`) and `cc-u32` (`:43-50`) removed; new `cha-w`; `ChaSt`, `Q4`,
  `qround`, `C0` to `C3`, `block-init`, `st-add`, `st-bytes` retyped; the
  header. Phase 54's fixtures and front end. The bench's `qround` copy.
- **Change:**
  - Every field of `ChaSt` and `Q4` is `(Bits 32)`; `qround` is
    `(-> (Bits 32) (Bits 32) (Bits 32) (Bits 32) Q4)` with its eight lines kept,
    `add` for `add32` and `rotl` at the literal for `rotl32`, so its first
    rotation reads `(rotl (bxor d a1) 16)` once in the file.
  - `(def C0 (Bits 32) (trunc 32 (i64->bits 1634760805)))`, and `C1` to `C3`
    alike.
  - `(def cha-w (-> Bytes I64 (Bits 32)) (lam (bs i) (load-le 32 bs i)))`, one
    line (R6). `block-init` builds
    `(cha-st C0 C1 C2 C3 (cha-w k 0) … (cha-w k 28) (trunc 32 (i64->bits ctr)) (cha-w n 0) (cha-w n 4) (cha-w n 8))`,
    `(i64->bits ctr)` once in the file.
  - `st-add` by `add`; `st-bytes` by `(store-le x0)` to `(store-le x15)`
    joined by `bcat` as `pack-u32`'s are.
  - `cx-run`'s byte xor stays on `I64` through `cc-at` (`K57.md:406-408`).
  - ⚑ *Superseded 2026-11-22 (CP-94) by step 3's header in §6, which states the counter `[1, 2^32)`, block 0 as `cha-block0` and the window; the block below is kept as written.* The header, step 3's target, replacing `:10-12`'s promise that a direct
    call never reads past a short buffer:

    ```
    ; ChaCha20: the block function and the stream xor, RFC 8439. N1 slice 1.
    ;
    ; The contract is typed (crypto-primitives/K57, E253). A key is a ChaKey and
    ; a nonce a ChaNonce, made by cha-key-of and cha-nonce-of from exactly 32 and
    ; 12 bytes; any other length is the parse's kr-len or nr-len. An entry's
    ; counter is (refine I64 (>= 0) (< 4294967296)), and a call outside it does
    ; not load. chacha-xor answers cx-wrap where a block's counter would pass
    ; 2^32 - 1, so it never reaches block 0 (RFC 8439 §2.4; block 0 keys
    ; Poly1305). No entry takes a round count. The words are Bits 32: each
    ; key and nonce word is a load-le 32, each output word a store-le.
    ;
    ; Until enforcement/N54 a module cannot keep its constructors or hide a def
    ; (records/author-calls.md:708 (a)), so an importer can build a ChaKey or a
    ; ChaNonce around a short buffer and call block-init or chacha-block on it,
    ; and can call rounds or dround at any count. Such a call reads no byte past
    ; the buffer: the first word that would leave it ends the program through
    ; the bounds class's fail routine (E250, E176).
    ```

  - The fixtures' inverse quarter round and their word reads and prints at
    `Bits 32`: a word read on `I64` enters by `(trunc 32 (i64->bits w))` and
    prints by `(bits->i64 (zext 64 x))`, `E250`'s instrument
    (`E250 SPEC:297-298`).
- **Gate rows:** F1, F2; every row of steps 1 and 2 re-run at `Bits 32`, AL
  reading 5,776 B (`K57.md:436-449`), a figure that moves being a finding
  re-pinned with both readings. **Mutants:** M-CCU32; the needles of M-ROT,
  M-C0, M-CUT16, M-BIT31 and M-SWAP67 move to their step-3 form; every red
  set re-measured.
- **Build:** the cycle, `C1 == C2`.
- **Size:** M, about 40 module lines rewritten and 15 removed; about 30
  fixture lines; the bench's copy about 10.

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same
> blob until two consecutive agree, a non-empty check before every `cmp`, a stop
> at `C4`. A comment-only edit counts.

## 4. Conformance gate

The gate is native on `E208`'s floor in `E250`'s and `E252`'s shape
(`E250 SPEC:274-288`, `docs/elements/specs/E252-range-guard-range-guard-lim-SPEC.md:215-231`):
a raw entry module `prog/gate-chacha20.chiral`, entry `gate-chacha20-main`,
importing `evidence/gate-judge` and `evidence/expect`, and from step 2
`evidence/pin` and `evidence/pin-text`, never `crypto/chacha`, no `extern` and
no `porttype`, every child through `gj-run` under a written `Deadline`, rows
`gj-row` or `ex-has`, ending in `gj-tally`. The front end
`tools/test/chacha20.sh` builds and never judges, and hands the judge
`<key> <path>` lines on stdin. Each mutant is a scratch `lib/` with one `edit`
(`tools/test/gate-judge.sh:46-51`), its needle matching one line once, and
every fixture's blob is resolved over that `JB_LIB` under
`CHIRALITY_NO_CACHE=1` (`judge_blob`, `tools/test/judge.sh:35-39`) and compiled
by the tracked binary (§2 R12). An edit that changes nothing is refused
(`prog/gate-shamir.chiral:641`). Each mutant runs over every row and pins its
whole red set, and an empty red set reads red as a survivor (`:649`).

**Instruments.** A child gets no argument, so the front end writes each case
(a pin path, line numbers, a record path, a buffer length) into a scratch
copy's `Str` and `I64` defs, `E248`'s probe form
(`tools/test/samples/e248_text_probe.chiral:8-16`). Three run fixtures:
`e253_block_fixture.chiral` (the quarter round, the block, the parses, the
laws, the allocation), `e253_stream_fixture.chiral` (`chacha-xor`'s rows) and
`e253_forged_fixture.chiral` (step 3, one child per case, since the case ends
the process). Each writes its records through `gj-write-path`; a word as 8
lowercase hex digits, bytes as lowercase hex, a parse or stream result as its
arm's name and its field. A counter the fixture computes or reads is guarded by
`(<=i 1 c)` (⚑ *was `(<=i 0 c)`; CP-94*) and `(<i c 4294967296)` before it reaches an entry, the guard the
type asks a caller for; a row at counter 0 applies `cha-block0`, the gate a listed importer (§6). A law row exits 0, or 1 plus the index of its first
failing case. The compile rows are programs the front end writes, each a few
lines importing `crypto/chacha`, read on their exit status and the first line
of stderr, the reason pinned as measured on the step that lands the row. The
judge reads each pin through `pin-open` with the digest carried in its `.meta`
(`E248 SPEC:216-220`) and parses the expected side itself, under
`pin-prov`; the laws and the compile rows are under `pv-meaning`. The status and
the line a failing load ends with are read from `E176`'s SPEC, as `E250`'s G7
reads them.

**Rows.**

| # | row | pin, lines | step |
|---|---|---|---|
| A1 | three programs ascribe `chacha-block` to `(-> ChaKey ChaNonce (refine I64 (>= 1) (< 4294967296)) Bytes)`, `chacha-xor` to `(-> ChaKey ChaNonce (refine I64 (>= 1) (< 4294967296)) Bytes ChaXorR)` and `cha-block0` to `(-> ChaKey ChaNonce Bytes)` by `the`; each loads and exits 0. ⚑ *was two programs at `(>= 0)`; CP-94* | none | 1 |
| N1 | `(chacha-xor b n 1 m)` with `b : Bytes`, refused at load, `type mismatch`. ⚑ *was counter 0, which the floor of §6 refuses on its own, so M-KTY would stay refused there; CP-94* | none | 1 |
| N2 | `(chacha-block k n 4294967296)` and `(chacha-block k n -1)`, written `(- 0 1)`, refused, `cannot prove refinement` (`lib/typing/diag.chiral:456`; ⚑ *audit 2026-11-22: now `lib/typing/diag.chiral:495`*) | none | 1 |
| N3 | `(chacha-xor k n 1 m 10)`, an entry given a round count, refused at load; the reason as measured. ⚑ *was counter 0, for the reason N1's ⚑ gives, M-NR in its place; CP-94* | none | 1 |
| P1 | `cha-key-of` over 31 bytes is `kr-len 31`, over 32 `kr-ok`; `cha-nonce-of` over 11 is `nr-len 11`, over 12 `nr-ok` | none | 1 |
| S1 | `chacha-xor` at counter 4294967295 over 64 zero bytes is `cx-ok`, its 64 bytes equal to `chacha-block` at 4294967295 | none | 1 |
| S2 | the same over 65 zero bytes is `cx-wrap` | none | 1 |
| L1 | the inverse law: the fixture's inverse quarter round, `qround`'s steps reversed by subtraction and right rotation, undoes `qround` on four declared samples, §2.1.1's input words, all zero, all ones, and `0x01234567 0x89abcdef 0xfedcba98 0x76543210` | none | 1 |
| L2 | the counter law: for `j` from 0 to 31, `chacha-block` at `2^j` differs from `cha-block0` (⚑ *was "from it at 0"; CP-94*), under key `00..1f` and nonce `000000090000004a00000000`, declared in the fixture | none | 1 |
| AL | `heap-allocated` (`lib/ports/process.port:36`) read around N and 2N chained `chacha-block` calls, nothing else between: the delta per added call is 5,776 B, pinned exact with 0 the stated target (`docs/arcs/parts/crypto-primitives-K20.md:53`, `:205`); a figure other than its pin is red, either sign | none | 1 |
| V1 | §2.1.1: `qround` on `RFC8439:307-310` equals `:314-317` | `RFC8439` | 2 |
| V2 | §2.2.1: `qround` on words 2, 7, 8 and 13 of `:352-355`, the state rebuilt, equals `:362-365`, its marks dropped (⚑ *audit 2026-11-22: the rows are `RFC8439:353-356` and `RFC8439:364-367`; `:352` is blank and `:362` the caption*) | `RFC8439` | 2 |
| V3 | §2.3.2: key `:528-529`, nonce `:533`, count `:535`; `chacha-block`'s 64 bytes equal `:577-580` | `RFC8439` | 2 |
| V4 | §2.4.2: key `:652-653`, nonce `:655`, counter `:657`; `chacha-xor` of `:680-687` is `cx-ok` of `:746-753`'s 114 bytes | `RFC8439` | 2 |
| V5 to V9 | A.1 #1 to #5 (`:1638-1660`, `:1662-1691`, `:1693-1715`, `:1717-1747`, `:1749-1771`): key, nonce and counter read from the vector; `chacha-block` equals its keystream dump, and at V5 and V9, counter 0, `cha-block0` does (⚑ *CP-94; audit 2026-11-22, read: V6 to V8 at counters 1, 1, 2 (`RFC8439:1672`, `:1703`, `:1727`) through `chacha-block`, V5 and V9 at counter 0 (`RFC8439:1648`, `:1759`) through `cha-block0` alone*) | `RFC8439` | 2 |
| V10 to V12 | A.2 #1 to #3 (`:1801-1823`, `:1825-1935`, `:1937-1975`): `chacha-xor` of the plaintext under the vector's key, nonce and initial counter is `cx-ok` of its ciphertext; at V10, initial counter 0 and 64 bytes, `cha-block0`'s 64 bytes XORed with the plaintext in the fixture equal it (⚑ *CP-94*) | `RFC8439` | 2 |
| V13 | libsodium: key, nonce and counter 0xfeffffff (`SODIUMCHACHA20:106-108`); `chacha-xor` over 160 zero bytes is `cx-ok` of `SODIUMCHACHA20EXP:38`'s bytes, three blocks crossing 0xff000000 | `SODIUMCHACHA20`, `SODIUMCHACHA20EXP` | 2 |
| V14 | five blocks minted by OpenSSL 3.0.20 under V13's key and nonce, counters 0xAAAAAAAA, 0xCCCCCCCC, 0xF0F0F0F0, 0xFF00FF00, 0xFFFF0000: `chacha-block` at each equals the pinned 64 bytes | the minted pin (§5) | 2, once pinned |
| F1 | `block-init` on `(cha-key b4)`, `b4` four bytes, with a 12-byte nonce at counter 1, ends with the class's status and one stderr line naming `load-le 32` and its upper bound, at `(cha-w k 4)`, the first word past the buffer | none | 3 |
| F2 | `block-init` on a 32-byte key with `(cha-nonce b11)`, `b11` eleven bytes, ends the same way at `(cha-w n 8)` | none | 3 |

V14's minting is reproducible: `openssl enc -chacha20 -K <key hex> -iv <counter, 4 bytes little-endian><nonce hex> -in <64 zero bytes>`.
Run 2026-10-15 in the session sandbox on OpenSSL 3.0.20, the command
reproduces `RFC8439:577-580` at counter 1 and, over 160 zero bytes at
0xfeffffff, `SODIUMCHACHA20EXP:38` byte for byte; the five blocks' first eight
bytes read `ae3dc5f8c7c6e2d7`, `c998078901040d77`, `801da584549d5ed0`,
`6b69c3a48ee023e1` and `ee0bc0ce7bae525d`, a check the pin's commit
repeats. The row is rank 2 once the pin meets clauses 1 to 5
(`docs/definitions/testing-floors.md:352-370`): committed, written by no build,
its digest at the `pv-fixed` row, its oracle and date in its `.meta`, five
lines a reader can check.

**Mutants.** Each edit is in `lib/crypto/chacha.chiral`. The needle sits on
one line and matches once in the file at the step that uses it; the
replacement is the needle with the change named. Step 1 spells the `I64`
operations as the tree holds them then (`band` or `bandi`, §3). The red set is
the rows' prediction at the step that lands the mutant and at each later step;
the measured set is pinned, and one that differs is a finding reported with
both.

| # | the edit, needle → replacement | lands | red at |
|---|---|---|---|
| M-ROT | `qround`'s first rotation: step 1 `(rotl32 (bxor d a1) 16)` → `(rotl32 (bxor d a1) 17)`; step 3 `(rotl (bxor d a1) 16)` → `(rotl (bxor d a1) 17)` | 1 | L1; from step 2, V1 to V13, V14 |
| M-DIAG | the first diagonal read as the first column: `(qround a0 b1 c2 d3)` → `(qround a0 b0 c0 d0)` | 2 | V3 to V14. V1 and V2 apply `qround` alone and stay green |
| M-C0 | `C0` + 1: `1634760805` → `1634760806` | 2 | V3 to V14 |
| M-R8 | 8 rounds: `(rounds s0 10)` → `(rounds s0 4)` | 1 | AL (fewer cells); from step 2, V3 to V14 |
| M-R12 | 12 rounds: `(rounds s0 10)` → `(rounds s0 6)` | 1 | AL; from step 2, V3 to V14 |
| M-FF | the feed-forward dropped: `(st-add s0 (rounds s0 10))` → `(rounds s0 10)` | 1 | AL (one state cell fewer, 136 B); from step 2, V3 to V14 |
| M-BOUND | the counter bound off by one: `(<i n 4294967296)` → `(<i n 4294967295)` | 1 | S1 |
| M-CTRTEST | the counter test dropped: `(<i n 4294967296)` → `true` | 1 | the module fails to load, `chacha-block`'s counter unproven at `cx-blocks` (R3): every run row, A1, and each compile row whose pinned reason differs from that refusal |
| M-KEY31 | the key parse accepting 31: `(=i (blen b) 32)` → `(or (=i (blen b) 32) (=i (blen b) 31))` | 1 | P1's 31-byte case |
| M-NONCE11 | the nonce parse accepting 11: `(=i (blen b) 12)` → `(or (=i (blen b) 12) (=i (blen b) 11))` | 1 | P1's 11-byte case |
| M-NR | an entry taking a round count: `Bytes ChaXorR) (lam (key nonce ctr msg)` → `Bytes I64 ChaXorR) (lam (key nonce ctr msg nr)`, on `chacha-xor`'s line. The count reaches no round; the requirement is the entry's type, and the rows read the type (R7) | 1 | A1's `chacha-xor`, N3 (it loads), and every row of the stream fixture, whose applications no longer type: S1, S2; from step 2, V4, V10 to V13 |
| M-KTY | the key typed `Bytes` at an entry, PRB-115's class: `(-> ChaKey ChaNonce (refine I64 (>= 1) (< 4294967296)) Bytes ChaXorR) (lam (key nonce ctr msg) (cx-blocks key` → `(-> Bytes ChaNonce (refine I64 (>= 1) (< 4294967296)) Bytes ChaXorR) (lam (key nonce ctr msg) (cx-blocks (cha-key key)` (⚑ *was `(>= 0)` on both sides; CP-94*) | 1 | N1 (it loads); A1's `chacha-xor`; the stream fixture's rows, as M-NR's |
| M-CTRW | the block entry's bound widened: `(< 4294967296)) Bytes)` → `(< 4294967297)) Bytes)` | 1 | N2's 2^32 case (it loads); A1's `chacha-block`, `conv` reading the constraints equal (`kernel.chiral:741-742`). ⚑ *Audit 2026-11-22: N2 alone. `the` checks by subtyping, the domain contravariant (`lib/typing/kernel.chiral:1033-1034`, `entails` on the constraints): a def at `(< 4294967297)` ascribed at `(< 4294967296)` loads (probe 27, scratch `E253-audit/`), one at floor 2 ascribed at floor 1 is refused (probe 29). A1 stays green under this mutant* |
| M-CUT16 | the counter word cut to 16 bits: step 1 `(band ctr M32)` → `(band ctr 65535)`; step 3 `(i64->bits ctr)` → `(i64->bits (bandi ctr 65535))` | 1 | L2 at `j` = 16 to 31; from step 2, V13, V14 |
| M-BIT31 | its bit 31 dropped: the same needles, `2147483647` for the mask | 1 | L2 at `j` = 31; from step 2, V13, V14 (every minted counter has bit 31 set) |
| M-SWAP67 | its bits 6 and 7 swapped: step 2 `(band ctr M32)` → `(bor (band ctr 4294967103) (bor (shl (band ctr 64) 1) (shr (band ctr 128) 1)))`; step 3 `(i64->bits ctr)` → `(i64->bits (bori (bandi ctr 4294967103) (bori (shli (bandi ctr 64) 1) (shri (bandi ctr 128) 1))))` | 2, with V14 | V14 at 0xAAAAAAAA alone. Green at L2 (2^6 and 2^7 trade places and each still differs from block 0), at V13 (bits 6 and 7 are equal in each of its three counters) and at the RFC rows (counters 0, 1, 2 and 42) |
| M-STEP8 | the stream's counter step wrapped at 8 bits: `(+ n 1)` → `(+ (band n 255) 1)`, `bandi` once step 2b has landed. ⚑ *was `(band (+ n 1) 255)`, red at S2 because block 2^32 masked to 0 passed the test; under the floor of §6 a 0 meets `(<=i 1 n)` false and answers `cx-wrap`, S2's own result, so that spelling has no step-1 killer; CP-94* | 1 | S2 (4294967295 steps to 256, a counter the guards admit, so the stream answers `cx-ok`); from step 2, V13 (0xfeffffff steps to 256) |
| M-CCU32 | `block-init`'s reads kept through `cc-u32`'s zero fill, each word entering by `trunc`: `(load-le 32 bs i)` → `(trunc 32 (i64->bits (bori (cc-at bs i) (bori (shli (cc-at bs (+ i 1)) 8) (bori (shli (cc-at bs (+ i 2)) 16) (shli (cc-at bs (+ i 3)) 24))))))`, on `cha-w`'s line | 3 | F1, F2, each returning a block. Every vector, law and parse row reads full-length buffers and stays green (`K57.md:262`) |

**Excluded, each equivalent:** the column quarter rounds reordered (m6,
`K57.md:116`); the counter word sign-extended from bit 31 under `trunc`
(x3, `K57.md:262`, `docs/arcs/parts/crypto-primitives-K71.md:347`); the
counter mask removed at step 1, since the entries' refinement and the walk's
test keep every counter `block-init` sees from an entry below 2^32
(`K57.md:260-262`); `rotr` for `rotl` at 16 (`K57.md:450-458`).

**Every row has a killer.** A1 by M-NR, M-KTY, M-CTRW, M-ZERO, M-ZERO-B (⚑ *audit 2026-11-22: A1 by M-NR, M-KTY, and by M-CTRTEST and M-WALK0, which stop the module loading; a widened bound or floor passes `the`'s contravariant check, probes 26, 27 and 30, so M-CTRW, M-ZERO and M-ZERO-B are N2's and N4's alone*); N1 by M-KTY; N2 by
M-CTRW; N3 by M-NR; N4 by M-ZERO, M-ZERO-B (⚑ *N4 and the A1 killers joined 2026-11-22; L2 also by M-ZLIT, V5, V9, V10 also by M-ZLIT; CP-94, §6*); P1 by M-KEY31, M-NONCE11; S1 by M-BOUND; S2 by M-STEP8;
L1 by M-ROT; L2 by M-CUT16, M-BIT31; AL by M-R8, M-R12, M-FF; V1 and V2 by
M-ROT; V3 to V12 by M-ROT, M-DIAG, M-C0, M-R8, M-R12, M-FF; V13 by those and
M-CUT16, M-BIT31, M-STEP8; V14 by those and M-SWAP67; F1 and F2 by M-CCU32.
P1's accepting cases are read by every vector row, each of which parses a
full-length key and nonce.

**Mutant count.** Twenty-two through step 3 (⚑ *was eighteen; M-ZERO, M-ZERO-B, M-WALK0 and M-ZLIT joined, §6; the follow-on step's M-LIST makes twenty-three when it lands; CP-94*). The catalog row's sixteen, plus M-KTY and M-CTRW,
which this SPEC adds because N1 and N2, the design's negative compile rows
(`K57.md:251-254`), named no mutant the run-the-mutant rule could run
(`docs/definitions/testing-floors.md:287-291`). The catalog and ledger rows
then read eighteen (§5, owed); twenty-two after CP-94.

- **Baseline:** no `tools/test/chacha20.sh`, no `prog/gate-chacha20.chiral`,
  no phase 54. Phase 31 runs `crypto.sh`: G1, the §2.3.2 block, and G2, the
  §2.4.2 cipher, with M1 red at both (`crypto.sh:268-311`), beside slice 2.
  `grep -n 'A\.1\|A\.2' tools/test/*.sh` returns nothing (`K57.md:78-79`).
- **Expected:** after step 1, phase 54 with step 1's rows `ok` and its
  eighteen mutants red (⚑ *was fourteen*), phase 31 as before; after step 2, V1 to V13 `ok`, V14
  `ok` once pinned, every mutant through M-SWAP67 red, and phase 31 holding
  slice 2 alone; after step 3, every row `ok` and all twenty-two red (⚑ *was eighteen*), AL at its
  pin.
- **Named phase:** 54, `run_phase 54 "ChaCha20's typed entry and its native gate (E253)"   chacha20.sh`.
- **Done when:** `prog/gate-chacha20.chiral`'s `gj-tally` exits 0 through
  `tools/test/chacha20.sh` with every row `ok` and all twenty-two mutants red (⚑ *was eighteen; step 4's row and M-LIST join when it lands, §6*) at
  their pinned sets, the suite shows phase 54 green and phases 31 and 50 green,
  and each step's cycle held at `C1 == C2`.

## 5. Residue and links

- **Deliberately unbuilt:**
  - the internals' export: `rounds`, `dround`, `block-init`, `cha-w` and the
    four constructors stay reachable by import, a named limit by
    `records/author-calls.md:708` (a) until `enforcement/N54`, when F1 and F2
    become negative compile rows (`K57.md:262`); and the module cut and the core's importer list (§6, step 4) until `N53`, `N54` and `N91` are built;
  - the AEAD's signatures and its one-time key (`crypto-primitives/K58`, after
    `E246`; `records/author-calls.md:714`);
  - the per-block allocation's zero: the 4,832 B of cells are
    `emitted-speed/X1` to `X3`'s under `K20`'s law, the 944 B of `store-le`
    cells and `bcat` `memory-discipline/M4` and `M8`'s
    (`docs/arcs/parts/crypto-primitives-K20.md:206`). The stream's figure,
    10,664 B a block plus its quadratic term (`K20.md:54`), is not pinned
    here; `K20`'s law owns it;
  - constant time (`crypto-primitives/K54`): the move adds branches on public
    values only, the parses on a buffer's length, the walk's two compares on
    the counter, `cha-w`'s guard on an offset and a length; (⚑ *audit 2026-11-22: a claim on the source form alone. No step branches or indexes on a key, nonce or message byte; what the emitted code does waits on `crypto-primitives/K54`, designed and unbuilt*)
  - the keystream's index (`E214`); P_MAX at the AEAD (`K58`); the inverse
    quarter round as a `lib/evidence/` module (`crypto-primitives/K72`).
- **Owed outside this file:**
  - **The revisit** of `docs/arcs/parts/crypto-primitives-K57.md` against §2
    R1, which settles step 1's `poly1305.chiral` clause and reaches
    `records/author-calls.md:714`'s scope, (i) to (iii) above. It clears this
    SPEC's `status: blocked`. ⚑ *Done: CP-76 settled (ii); this SPEC cleared at CP-94, 2026-11-22.*
  - **The pin for the five minted blocks** under `.planning/sources/`, a
    `.txt` of five lines, each a counter in hex and its 64 bytes in hex, and a
    `.meta` naming OpenSSL 3.0.20, the mint date 2026-10-14, the key, the
    nonce and the command above, with the `sha256` line every `.meta` carries
    (`tools/xlat/xlat.sh:97`). V14 and M-SWAP67 wait on it.
  - **`crypto-primitives/K58`:** under (ii), its part 5 starts from call sites
    already on the parses, and its m12 and m14, the seal's and the open's
    `cc-args-ok` tests dropped (`docs/arcs/parts/crypto-primitives-K58.md:234`,
    `:236`), leave with step 1; its Q7 (`:543`) reads the three call sites as
    the revisit settles them (⚑ *settled (ii), CP-76; (i) not taken*). ⚑ *Superseded by CP-76, kept as written: "Under (i), its part 5 carries step 1's
    `poly1305.chiral` edit and lands with it."*
  - **The catalog and ledger rows** (`docs/elements/catalog.md:684`,
    `docs/elements/ledger.md:506`): twenty-two mutants, M-KTY and M-CTRW added, and M-ZERO, M-ZERO-B, M-WALK0, M-ZLIT (⚑ *was eighteen; CP-94*), the counter `[1, 2^32)` and `cha-block0` in the title;
    the ledger's "sixteen named mutants" likewise.
  - **`crypto-primitives/K56`'s Q5** (`docs/arcs/parts/crypto-primitives-K56.md:294`):
    "G3 stays in both until `N39` lands" reads against the one-gate-per-module
    rule (§2 R13); `E254`, minted from it (`docs/elements/catalog.md:685`),
    owes in its SPEC the same retirement of G3 and M2 from phase 31, and a
    phase number other than 54, which this SPEC claims.
  - **`enforcement/N39`** (`docs/arcs/enforcement-arc.md:593`): after step 2,
    phase 31 holds Poly1305 and the AEAD alone, and its port covers no ChaCha20
    row.
  - **`E245` step 2b's file list** (`E245 SPEC:679-706`): if step 1 lands
    first, `tools/test/chacha20.sh`'s needles and `tools/test/samples/e253/`
    join the rename, and the module's count of applications moves.
  - Unchanged from the design audit (`K57.md:642-652`), less what `f564afb9`
    closed (the second-form note's `:150` and `:202`, the cell `:1222`): the
    `FD` row for `SODIUMCHACHA20`, `SODIUMCHACHA20EXP`, `SODIUMCHACHA20REF`
    and `WYCHEPROOFCCP`, and Q14's Wycheproof row. The cell `:1222` then reads
    twenty-two mutants (⚑ *was eighteen*), with the catalog row.
- **Follow-on:** `enforcement/N54` (the constructors hidden, F1 and F2 to
  compile rows); `crypto-primitives/K58` (the AEAD onto the records);
  `crypto-primitives/K54`; `emitted-speed/X1` to `X3`, `memory-discipline/M4`
  and `M8` (the allocation's zero); `crypto-primitives/K72`.
- **Related:** [[arcs/crypto-primitives-arc]],
  [[arcs/parts/crypto-primitives-K57]], [[arcs/parts/crypto-primitives-K58]],
  [[arcs/parts/crypto-primitives-K56]], [[arcs/parts/crypto-primitives-K20]],
  [[arcs/parts/crypto-primitives-K16]], E176, E205, E208, E214, E245, E246,
  E247, E248, E250, E252, [[decisions/decision-chacha20-second-form]],
  [[records/findings]] FD-49, FD-104, FD-129, FD-135, FD-137, FD-141.

## 6. The counter rule, from the revisit against CP-93 (2026-11-22)

`revisit`, CP-94. **Trigger:** `records/crypto-primitives.md:850-857` (CP-93)
and `docs/arcs/parts/crypto-primitives-K57.md` §8 (`:654-861`), with R1's
clearing that `records/crypto-primitives.md:706-714` (CP-76) owed. **Verdict:
AMEND.** Shape A stands; the entries' counter narrows to `[1, 2^32)`, one def
holds block 0, and a follow-on step gives that def its reach. Where this section
and §1 to §5 differ, the ⚑ on the earlier line points here.

**Probes,** this SPEC's scratch `E253-revisit/`, `bash run.sh <name>` on the
released binary, re-running the design's: probe 11, a def over
`(refine I64 (>= 1) (< 4294967296))` applied at 0, `load: cannot prove
refinement`; probe 12, the walk casing `(<=i 1 n)` then `(<i n 4294967296)`, run
at 0, exit 8, the first guard's false arm; probe 13, the same walk at 1, exit 1;
probe 14, the walk's first guard read `(<=i 0 n)`, `load: cannot prove
refinement`, M-WALK0's spelling.

### R16, the §2 row that joins

| # | target | the design assumed | the file admits | verdict |
|---|---|---|---|---|
| R16 | the counter at the entries, and block 0 | `[0, 2^32)` at both entries, the AEAD's counter-0 safety handed to `K30`'s nonce and `K55`'s generator (`docs/arcs/parts/crypto-primitives-K57.md:242`, `:318`, each ⚑ by CP-93) | `pl-otk` applies `chacha-block` at 0 (`lib/crypto/poly1305.chiral:209-210`); CP-85's probes reach counter 0 under the session key through both entries; a refinement with floor 1 refuses a literal 0 at load (probe 11), and one literal comparison discharges it (probes 12, 13) | constrains: both entries at `(refine I64 (>= 1) (< 4294967296))`; block 0 one total def, `cha-block0`; a run-time refusal at 0 is refused, since it refuses the generator too (`docs/arcs/parts/crypto-primitives-K78.md:136-144`); the reach of `cha-block0` a module boundary, step 4 |

**Counter 0 is forbidden at the entries to every caller**
(`docs/arcs/parts/crypto-primitives-K57.md:734-750`). No caller that is not the
AEAD's key generator uses it (the census at `:727-732`). A rule keyed on a use
label cannot hold while any module can parse the same 32 bytes as a `ChaKey`.
The cost is one block: from one key and nonce the bare stream gives 2^32 − 1
blocks, the AEAD's P_MAX (`RFC8439:1212-1213`), and RFC 8439 lets the initial
counter be any number (`RFC8439:606`). The AEAD keys Poly1305 from block 0 and
starts the stream at 1 (`RFC8439:1028-1029`, `:1250`), as the translation reads
it (`docs/translations/aead-chacha20-poly1305.md:51-52`). The three published
rows at counter 0, A.1 #1, A.1 #5 and A.2 #1, run through `cha-block0` from the
gate (V5, V9, V10).

### Step 1, the defs that join

The counter is a refined `I64` at the entries, as the design writes it
(`docs/arcs/parts/crypto-primitives-K57.md:681-682`); `block-init` keeps a plain
`I64` (R4) and applies it at the literal 0 for `cha-block0`.

- `(def cha-run (-> ChaSt Bytes) (lam (s0) (st-bytes (st-add s0 (rounds s0 10)))))`,
  one line, so `(rounds s0 10)` and `(st-add s0 (rounds s0 10))`, the needles of
  M-R8, M-R12 and M-FF, each sit once in the file.
- `(def cha-block0 (-> ChaKey ChaNonce Bytes) (lam (key nonce) (cha-run (block-init key nonce 0))))`,
  one line. It is total: 64 bytes over the records, no sum and no refusal.
  `(block-init key nonce 0)` sits once in the file, M-ZLIT's needle. No other
  def in the tree passes counter 0 to the block.
- `chacha-block` applies `cha-run` (§3 step 1), `cx-blocks` guards from
  `(<=i 1 n)`, and `chacha-xor` takes the same counter; `pl-otk` is
  `(bslice (cha-block0 key nonce) 0 32)`.
- Step 1's header adds, after the counter line: block 0 is `cha-block0`, the
  one-time key's block (RFC 8439 §2.6), which no entry reaches; and the window,
  in these words: "Until enforcement/N91 is built and E253's step 4 names
  crypto/chacha-core's importers, a module that imports crypto/chacha can apply
  cha-block0, or block-init at 0, and so compute block 0, the Poly1305 key,
  under any session key it holds. The entries refuse counter 0 at load." (⚑ *audit 2026-11-22: the reach is wider, and the header names it: until `enforcement/N54` the importer can also build a `ChaSt` with word 12 at 0 by `cha-st` and apply `cha-run`, or `rounds`, `st-add` and `st-bytes`. Step 4 moves all of these into the core, so the window's end is unchanged*)
- Size: about 6 module lines more than §3 step 1 states.

### Step 3's header, replacing the block in §3 step 3

```
; ChaCha20: the block function and the stream xor, RFC 8439. N1 slice 1.
;
; The contract is typed (crypto-primitives/K57, E253). A key is a ChaKey and
; a nonce a ChaNonce, made by cha-key-of and cha-nonce-of from exactly 32 and
; 12 bytes; any other length is the parse's kr-len or nr-len. An entry's
; counter is (refine I64 (>= 1) (< 4294967296)), and a call outside it does
; not load. chacha-xor answers cx-wrap where a block's counter would pass
; 2^32 - 1, so it never reaches block 0. Block 0 keys Poly1305 (RFC 8439
; §2.6) and is cha-block0 alone. No entry takes a round count. The words are
; Bits 32: each key and nonce word is a load-le 32, each output word a store-le.
;
; Until enforcement/N54 a module cannot keep its constructors or hide a def
; (records/author-calls.md:708 (a)), so an importer can build a ChaKey or a
; ChaNonce around a short buffer and call block-init or chacha-block on it,
; and can call rounds or dround at any count. Such a call reads no byte past
; the buffer: the first word that would leave it ends the program through
; the bounds class's fail routine (E250, E176). Until enforcement/N91 is
; built and E253's step 4 names crypto/chacha-core's importers, a module that
; imports this one can apply cha-block0, block-init at 0, or cha-run over a state built by cha-st, and so compute
; block 0 under any session key it holds.
```

### Rows and mutants that join

| # | row | pin, lines | step |
|---|---|---|---|
| N4 | `(chacha-block k n 0)` and `(chacha-xor k n 0 m)`, each in a program of its own, refused at load, `cannot prove refinement`: the spellings of CP-85's two probes | none | 1 |

| # | the edit, needle → replacement | lands | red at |
|---|---|---|---|
| M-ZERO | `chacha-xor`'s floor read as 0: `(>= 1) (< 4294967296)) Bytes ChaXorR)` → `(>= 0) (< 4294967296)) Bytes ChaXorR)` | 1 | N4's stream case (it loads); A1's `chacha-xor` (⚑ *audit 2026-11-22: N4's stream case alone; A1 passes a floor of 0 ascribed at 1, probes 26 and 30*) |
| M-ZERO-B | `chacha-block`'s floor read as 0: `(>= 1) (< 4294967296)) Bytes)` → `(>= 0) (< 4294967296)) Bytes)`. `cx-blocks` still proves the narrower floor, so the module loads | 1 | N4's block case (it loads); A1's `chacha-block` (⚑ *audit 2026-11-22: N4's block case alone, as M-ZERO's*) |
| M-WALK0 | the walk's first guard read from 0: `(<=i 1 n)` → `(<=i 0 n)` | 1 | the module fails to load, `chacha-block`'s counter unproven at `cx-blocks` (probe 14): every run row, A1, and each compile row whose pinned reason differs, as M-CTRTEST |
| M-ZLIT | `cha-block0`'s literal read as 1: `(block-init key nonce 0)` → `(block-init key nonce 1)` | 1 | L2 at `j` = 0 (block 1 equals `cha-block0`); from step 2, V5, V9, V10 |

The excluded mutants of §4 hold: with the counter mask removed at step 1, every
counter `block-init` sees is below 2^32, `cha-block0`'s 0 included.

### Step 4: the module cut and the core's importer list. Waits on `N53`, `N54`, `N91`

- **Waits on** `enforcement/N53` (`E331`, audited, unbuilt), `enforcement/N54` ⚑ *2026-11-22 (CP-97): step 4 also waits on `K58` part 5, since `crypto/poly1305` is not on the core's importer list and `pl-otk` calls block 0 until then. CP-98: part 5 takes `K30`'s token through `E246` step 4, so step 4 waits on `K30` too (`designed`, `unminted`; `docs/arcs/parts/crypto-primitives-K58.md:778-913`).*
  (open, no design) and `enforcement/N91` (open, no design;
  `docs/arcs/enforcement-arc.md:1698`, whose row records that neither a fixture
  module nor "roots get an identity" can be built as stated until its design
  says what tells a gate run from a product run). The step is written to the
  property; each spelling that names an `N91` form is fixed when that design
  lands, and this step is re-audited then.
- **Target:** new `lib/crypto/chacha-key.chiral`, `(module crypto/chacha-key)`:
  `ChaKey`, `ChaNonce`, `ChaKeyR`, `ChaNonceR`, `cha-key-of`, `cha-nonce-of`,
  open to every importer, since the core and every caller of the entries name
  the records. New `lib/crypto/chacha-core.chiral`, `(module crypto/chacha-core)`:
  `ChaSt`, `Q4`, `C0` to `C3`, `qround`, `dround`, `rounds`, `cha-w`,
  `block-init`, `st-add`, `st-bytes`, `cha-run`, `cha-block0`, and the typed
  block `cha-block-at (-> ChaKey ChaNonce (refine I64 (>= 1) (< 4294967296)) Bytes)`,
  today's `chacha-block` body. Its importers are named: `crypto/chacha`,
  `crypto/otk`, and the gate identities of `E253` and `E246`, never `<root>`. (⚑ *audit 2026-11-22: the gate identities are `N91`'s form, which its row says cannot be built as stated until its design tells a gate run from a product run; this list waits on that design with the rest of the step*) ⚑ *2026-11-22 (CP-97): no `E246` gate row imports `crypto/chacha-core`, so the `E246` gate identity has no consumer and leaves the list.*
  `lib/crypto/chacha.chiral` keeps `ChaXorR`, `chacha-block` as the one-line
  application of `cha-block-at`, `cx-blocks`, `cx-run` and `chacha-xor`, and
  defines no def that applies `cha-block0` or `block-init`. `crypto/otk`'s
  `otk-c0-bytes` imports the core. The gate's fixtures carry `N91`'s identity
  for `E253`. (⚑ *audit 2026-11-22: so do A1's `cha-block0` program, which imports `crypto/chacha-core` from this step, since N5's second case refuses it through `crypto/chacha`, and the fixtures of L2, V5, V9 and V10*) The bench (`tools/bench/crypto-kernel.sh:79`, `:251`, and its loops
  over `block-init`, `rounds` and `st-add`) is no gate: it moves onto the
  entries and `cha-block0` under an identity `N91` gives it, or onto the
  entries alone.
- **Conditions on the enforcement designs,** as
  `docs/arcs/parts/crypto-primitives-K57.md:716-723` states them: `N53`'s
  question (1) answered so that an import does not carry the imported module's
  names onward, or `N91` refusing a carried name of a listed module; `N91`'s
  gate identity for `E253`'s and `E246`'s fixtures; an identity or a move for
  the bench.
- **The key-index census.** `E214`'s C6 pins `crypto/chacha` by name as a
  keyed module with no guarantee line, beside the row that moves it, and a new
  keyed `crypto/` module outside the index reddens C6
  (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:286-294`);
  every `crypto/` module states a guarantee line, a def typed `(List KeyGuar)`
  over `lib/crypto/keyguar.chiral` (`:28-31`, `:102`). (⚑ *audit 2026-11-22: the two line numbers are `E214`'s SPEC's; `lib/crypto/keyguar.chiral` is a file `E214` adds and has not built*) Both new modules name
  `ChaKey`, so neither takes the empty line. Owed to whichever of step 4 and
  `E214`'s census lands second, in that commit: `crypto/chacha-key` and
  `crypto/chacha-core` join C6's pin beside `K57`; or, if ChaCha20's key is on
  the index by then, each states its line in its own def typed
  `(List KeyGuar)`, importing `crypto/keyguar`. The pin edit is `E214`'s gate's.
- **Gate row N5** (step 4): a program whose module is not on the core's list
  imports `crypto/chacha-core` and applies `cha-block0`, refused at load; and a
  program importing `crypto/chacha` alone that names `cha-block0`, refused at
  load (`N53`'s condition). Each reason as measured.
- **Mutant M-LIST** (step 4): the core's list widened by N5's first program's
  identity, spelled in `N91`'s form; red at N5's first case. Every earlier
  needle moves to the file that then holds its def and matches once there;
  M-ZERO-B's needle stays on `chacha-block`'s line in `crypto/chacha`, where a
  floor of 0 no longer loads against `cha-block-at`, so its red set becomes
  every row, M-CTRTEST's form. Every red set is re-measured. Twenty-three
  mutants.
- **Build:** the cycle, `C1 == C2`. **Size:** M, about 30 module lines moved,
  two module headers, the fixtures' identity, about 40 gate lines.

### The order across elements, and the window

| commit | what lands | the premise "the session key reaches counter 0 only through the one-time-key generator" |
|---|---|---|
| today | `pl-otk` applies `chacha-block` at 0; the entries admit 0 | false |
| 1 | `E253` step 1: the entries at `[1, 2^32)`, `cha-run`, `cha-block0`, `pl-otk` on `cha-block0` | false against a module that imports `crypto/chacha` and applies `cha-block0`, or `block-init` at 0 (⚑ *or `cha-run` over a state built by `cha-st`; audit 2026-11-22*); the entries hold |
| 2 | `E246` steps 4 and 5: `otk-c0-bytes`, the file's one counter-0 call, applies `cha-block0` (`docs/elements/specs/E246-one-time-key-key-material-SPEC.md:222-231`, `:254`); that SPEC's touch is owed to it | as at 1 | ⚑ *2026-11-22 (CP-97, the `E246` SPEC's re-audit): the order printed here and at `docs/elements/specs/E253-chacha20-held-requirements-2-3-SPEC.md:694` and `:812` is not buildable, since `E246` step 1 waits on `enforcement/N53` and `N54` and its step 3 on `N91`. The order the waits allow: `E253` step 1; `N53` and `N54`; `E246` steps 1 and 2; `N91`; `E246` step 3; `E246` steps 4 and 5; `K58` part 5; `E253` step 4.*
| 3 | `crypto-primitives/K58` part 5: `aead-seal` and `aead-open` onto `E246`'s record, `pl-otk` gone | as at 1 |
| 4 | `enforcement/N53` (`E331`), `N54`, `N91` built | as at 1 |
| 5 | `E253` step 4 | true at the loader |

`E253` steps 2 and 3 commute with commits 2 and 3. **The window, a limit with
its end:** from today until step 4 lands, which cannot be before `N53`, `N54`
and `N91` are built, a module that imports the ChaCha20 module can compute block
0, the Poly1305 key, under a session key it holds, so the premise is false.
From step 1 the entries refuse counter 0 at load, closing the spellings CP-85
measured. The window ends at step 4's commit. It is the window
`docs/arcs/parts/crypto-primitives-K55.md` §8 states for the bare Poly1305
kernel. It is no interim: the rule is whole at step 1, and its reach half is
those rows' to hold.

### What rests on this SPEC

- **`crypto-primitives/K78`'s fold holds.** After this amendment `chacha-block`
  is `(cha-run (block-init key nonce ctr))`, total over typed records and
  `[1, 2^32)`; `cha-run` and `cha-block0` are total. No def in the module
  refuses at the value level and none returns a sum but `chacha-xor`'s
  `ChaXorR`, as before. PRB-115's residue closes at step 1, since the run-time
  empty value leaves with `cc-args-ok`
  (`docs/arcs/parts/crypto-primitives-K78.md:160-162`). The lines `K78`
  cites here, `:194-215` and `:226`, keep their numbers.
- **`E84`'s stream step.** `E84` step 7 decides the stream's refusal by
  `cc-args-ok` on the first and the last counter and replaces `cx-blocks` by
  `cx-fill` (`docs/elements/specs/E84-sized-byte-builder-formerly-alloc-SPEC.md:629-649`,
  `:634-635`); step 1 removes `cc-args-ok`. The respelling is owed to
  whichever lands second. If step 1 lands second, it retypes `cx-fill` in
  place of `cx-blocks`, R3's two guards at each block `cx-fill` takes, and the
  needles of M-BOUND, M-CTRTEST, M-STEP8 and M-WALK0 re-sited there. If `E84`
  step 7 lands second, its refusal reads the entry's type and answers
  `cx-wrap` where it answered `cc-empty`, and its MC1 is respelled on the
  surviving test. Each red set is re-measured.
- **`Bits 32`.** The words move at step 3, which waits on `E245` steps 1 to 4
  and `E247` steps 1 to 3 (§3); width 32 enters with this row as its consumer
  (`docs/arcs/parts/crypto-primitives-K66.md:235`, decision 2). The counter at
  the entries stays a refined `I64`, so step 1 builds before `Bits` lands
  (§3, "The entry retype builds before `Bits` lands").
- **Owed outside this file:** `E246`'s SPEC, steps 4 and 5 on `cha-block0`;
  the catalog and ledger rows at twenty-two mutants, the counter and
  `cha-block0`; `enforcement/N91`'s consumers and the conditions above;
  `K58` reading its half against the rule; the pin for the five minted blocks
  (§5). (⚑ *audit 2026-11-22: and the wire bank's output map. `docs/elements/specs/E407-output-budget-check-every-primitive-SPEC.md:24-27` (draft) reddens on a file under `lib/crypto/` that no map row names; the map holds `crypto/chacha` at `docs/banks/wire.md:894`. Step 4's two files owe a row each, `crypto/chacha-key` and `crypto/chacha-core`, written in that commit if `E407` has landed, or by `E407`'s commit if step 4 lands first*) The pending SPEC audit covers all of this file, §1 to §6: it has never
  passed one.

**Prior art.** No `FD` row pins how a library keeps an AEAD key from raw
ChaCha20 at counter 0 (`docs/arcs/parts/crypto-primitives-K57.md:844-851`,
queried there, 0 rows). RFC 8439's AEAD starts the stream at 1
(`RFC8439:1250`). libsodium's `crypto_stream_chacha20_ietf_xor_ic`, from
memory and unpinned, takes any initial counter over the same key as its IETF
AEAD, leaving the separation to the caller, the form this rule refuses. Owed
research, as the design owes it.

## 7. SPEC audit, 2026-11-22

`pipeline-audit`, SPEC level, the whole file, §1 to §6. Bundle
`python3 tools/pack/pack.py E253 --audit spec`. Probes in this audit's scratch
`E253-audit/`, `bash run.sh <name>` on the released binary. **Verdict: PASS after
twenty fixes, each a ⚑ on its line, no line moved. No FLAG.**

**The counter rule.** Probes 11, 12 and 14 re-run: `cannot prove refinement`,
exit 8, `cannot prove refinement`, as §6 records them.
(a) The walk at the top: `n` is a plain `I64` in `cx-blocks`, so `(+ n 1)` reaches
2^32 and never wraps; the guards sit before the one block call, and 2^32 − 1 is
made (probe 24: the walk at 4294967295 reaches the refined def, at 4294967296
takes the upper guard's false arm, exit 9). Block 2^32 − 1 is the last of the
2^32 − 1 blocks `RFC8439:1212-1213` allows from 1; S1 reads it, S2 the wrap.
(b) A refinement on `I64` is checked at load only and no run-time check exists:
a computed counter is refused at load (probe 20, `(+ x 1)`; probe 25, `c + 1` from
a refined `c`), `the` checks rather than casts (probe 21), and neither a def
typed at the base (probe 22, `type mismatch`) nor a wrapper (probe 23) launders
the refinement. The type half holds from step 1 with nothing unchecked.
(c) The window: `cha-block0` is an exported top-level def from step 1. §6 states
the window and its end at step 4 in plain words (`:580-585`, `:697-705`), N5
and M-LIST land at step 4 alone, and no earlier row claims confinement. The
reach also covers `cha-run` over a state built by `cha-st`, now named at `:585`,
`:609` and `:691`.

**Vectors.** Phase 31 runs two ChaCha20 vectors today, §2.3.2 and §2.4.2 at
counter 1 (`tools/test/crypto.sh:26-30`), and V3 and V4 carry both. The twelve
RFC rows are V1 to V12; the three at counter 0 (`RFC8439:1648`, `:1759`,
`:1811`) run through `cha-block0` at V5, V9 and V10, none dropped. N1 and N3 at
counter 1 are right: at 0, N4's refusal would mask M-KTY and M-NR. V14's five
OpenSSL blocks are stated as owed a pin (`:157-162`, `:488-492`) and V14 lands
only once pinned.

**Mutants.** Eighteen at step 1, twenty-one at step 2, twenty-two at step 3,
twenty-three with M-LIST, counted from §3 and §6. Killers: M-ZERO by N4's
stream case, M-ZERO-B by N4's block case, M-WALK0 by the load failure (probe 14),
M-ZLIT by L2 at `j` = 0 and from step 2 V5, V9, V10, and M-LIST by N5's first
case. `(rounds s0 10)` sits once, in `cha-run`, which both `chacha-block` and
`cha-block0` apply, so no one-line edit changes the round count on one path
only; an edit to `cha-block0`'s line alone is convicted by M-ZLIT's rows, and at
step 1 also by phase 31's G4, whose seal keys Poly1305 through `pl-otk`.
**Fixed:** `the` checks an ascription by subtyping with a contravariant domain
(`lib/typing/kernel.chiral:1033-1034`). A def at a wider floor or bound
ascribed at the narrower type loads (probes 26, 27, and probe 30, which runs it),
and the reverse is refused (probe 29). A1 does not convict M-CTRW, M-ZERO or
M-ZERO-B, and their red sets and A1's killers are fixed at `:420`, `:434`,
`:621` and `:622`. Each still has its killer, N2 or N4.

**R1.** CP-76 (`records/crypto-primitives.md:706-714`) took (ii); it is applied
at `:16-22`, `:65`, `:81-107`, `:136-139`, `:154-156`, `:178`, `:484-487` and
`:496`. One remnant of (i) stood outside a ⚑ at `:497-498` and is now under one.

**Other fixes.** Tier: `:108` cited `.planning/protocol/reconcile.md`, now CP-76.
Citations: `kernel.chiral` lines at `:66` and `:420`, `diag.chiral:456` to
`:495` at `:368`, the RFC state rows `:353-356` and `:364-367` at `:75` and
`:377`, V5 to V9's counters at `:380`. Forged key: `:225` states the zero-fill
window from step 1 to step 3 with its end, rows F1 and F2 then, and N54 after.
Timing: `:480` claims the source form alone and names `K54` for emitted code.
Neighbours: `:646` says the gate identities inherit `N91`'s unbuilt-as-stated
form; `:651` moves A1's `cha-block0` program and the counter-0 fixtures under
step 4's identity; `:666` says `keyguar` is unbuilt; `:736` owes the wire map's
two rows to `E407`.

**Held.** `K78`'s fold: no value-level refusal and no sum on `chacha-block`,
PRB-115 closing at step 1 (`:709-716`). `E84`'s respelling is owed to whichever
lands second (`:717-726`). Order and waits (`:150-170`, `:686-697`): step 1 waits
on no build, and step 3 alone carries the `Bits` move. No step branches on a
key, nonce or message byte (`lib/crypto/chacha.chiral:35-50`, `:168-176`). The
bench never reaches counter 0 (`tools/bench/crypto-kernel.sh:78`, `(<i 0 i)`),
so `:575-576` holds.

**Prior art.** Unchanged from §2 and §6: no `FD` row pins how a library keeps
an AEAD key from raw ChaCha20 at counter 0, and the libsodium and Wycheproof
`FD` row stays owed. This run did no web research.

**Next:** implementation of step 1, after the memopts track finishes. The
owed list of §6 (`:732-737`) stands, plus the wire map's rows.
