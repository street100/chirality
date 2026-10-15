---
element: E254
slug: poly1305-held-requirement-3-by
title: **Poly1305 held to requirement 3 by vectors and laws, with no second form, its byte reads load-le 32 and its tag words store-le 32, each …
design: arcs/parts/crypto-primitives-K56.md
status: audited
updated: 2026-10-15
---

# E254 SPEC: **Poly1305 held to requirement 3 by vectors and laws, with no second form, its byte reads load-le 32 and its tag words store-le 32, each …

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/crypto-primitives-K56.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Read against the tree at `ef59df9a`, whose `lib/crypto/poly1305.chiral` is the
module the design measured at `2e20161` (byte-identical to the `k56-revisit`
copy). Bare `:N` cites in this file are into `lib/crypto/poly1305.chiral`.

## 1. Deliverable

- **After this runs:** phase 55 judges Poly1305 natively: RFC 8439's twelve MAC
  rows read in place from the pin through `E248`'s `pin-open`, the ring's laws,
  2^130 ≡ 5 and `f-final` at two edges on declared samples, and a 31-byte key
  ending through `E176`'s routine, each of twenty-four mutants run and red at
  its whole pinned set; and the kernel reads its twelve words by `load-le 32`,
  writes its four tag words by `store-le 32`, and reads each full block in
  place, 144 B a block where it allocates 168 B today.
- **Chosen shape:** Shape A, no second form (`K56.md` §5, `:275-286`; Q1 under
  `records/author-calls.md:707`), with §8's words at `Bits 32` riding in this
  element (Q17, `K56.md:505`) and §9's short-key row and r1, r4, r5 (`:692-714`).
- **Non-goals:**
  - the one-time key, A.4 and the `pl-otk` mutants p13 and p14: `E246`'s (Q21, `K56.md:509`);
  - §2.8.2's tag and phase 31's G4 to G6: `K58`'s and `enforcement/N39`'s (Q5).
    G3 and M2 leave phase 31 at step 2 under the one-gate rule (§2), so phase 31 keeps the AEAD's rows alone;
  - the select's constant time: `crypto-primitives/K54` (Q8);
  - the tag's index: `E214` (Q7);
  - the allocation row: `K20`'s gate pins the figure, `emitted-speed/X1` to `X3` own the cells (Q18);
  - `le-u64` (`:189-190`) and the AEAD's three `crypto/chacha` calls (`:210`, `:222`, `:253`): `K58`'s;
  - `xq2` as a gate row: it enters only as a minted vector under `docs/decisions/decision-chacha20-second-form.md:188` and goes to the author's batch (`K56.md:486-489`).

## 2. What the code forces

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| the gate's form | E205 §4's native judge on E208's floor (`K56.md:207-209`) | phase 42 is the built instance: a front end that builds a fixture over `lib/` and one over a scratch `lib/` per mutant, refusing a needle that does not match once, and a judge run last that pins each mutant's whole red set (`tools/test/shamir.sh:40-84`; `prog/gate-shamir.chiral:22-53`) | agrees |
| the mutant edit | each mutant one edit on one line, its needle matching once (`tools/test/gate-judge.sh:46-51`) | 21 of the 24 are. p1 drops the clamp from four words on four lines (`:65-68`). p8 reweights ten folds over `:87-94` and `:102`; p8b adds `:119` and `:125`. The design's harness wrote p8's ten as one replace-all (`k56-revisit/mut.sh`, `ALL:`). Each of the ten is a distinct needle matching once, measured by `grep -cF` at `ef59df9a`, so the three become chains of needle-once edits on one scratch copy: 4, 11 and 13 edits | constrains. ⚑ *Audit 2026-10-15: `E250` and `E252` reach one edit per mutant by laying out new code (`E250 SPEC:137`, `E252 SPEC:471-476`). This module is live and step 1 changes no kernel line, so p1, p8 and p8b cannot be one edit without a kernel edit. The chain is `edit` called once per link, each link refused unless its needle matches once and the file changes (`gate-judge.sh:46-51`); a refused link hands in the base source whole (§3). The 26 needles of steps 1 and 2 written in today's spelling (p1's four in `band`) each count 1 by `grep -cF` on the live module; p2 to p4 are written suffixed and read once `E245` step 2b lands. The ten fold needles are distinct, two on each of `:87`, `:88`, `:90` and `:92`, which `edit`'s first-occurrence `awk` meets one needle at a time* |
| the rows read in place | `K24`'s reader, now `E248`'s `pin-open`, step 4 (`K56.md:137`, `:383`) | `pin-text` is built (step 1, `7c3b9a76`). Its hexdump reader reads A.3 #1 to #4 (`RFC8439:1990-2153`). Its colon reader reads §2.5.2's tag (`:973`) and the key's two halves (`:916` r, `:912` s), each one line. The key material at `:908-909` breaks a byte across the line end (`01:0` then `3:80`), so the halves are read in its place. A.3 #5 to #11 (`:2159-2274`) are bare spaced rows: no offset column, which `pt-dump-go` refuses (`lib/evidence/pin-text.chiral:308-310`), and many words, of which `pin-colon` reads the last (`:326-330`). No reader of the seven parses them. `testing-floors.md:361-364` clause 3 has a `pv-fixed` anchor carry its real digest, and a judge that reads a pin waits on `E248` (`docs/arcs/parts/crypto-primitives-K24.md:426`) | constrains: an eighth reader, `pin-rows`, lands with its consumer (`docs/decisions/decision-primitive-with-consumer.md`), and the RFC rows wait on `pin-open`. ⚑ *Audit 2026-10-15: read "no reader of the six" and "a seventh step-1 reader"; step 1 built seven, `pin-rho` to `pin-escapes` (`lib/evidence/pin-text.chiral:22-30`, `7c3b9a76`). The reader is this element's to write: `E248` builds no format a consumer's pin alone needs (`E248 SPEC:37`) and leaves E220's three to E220 (`:285-286`). It writes `E248`'s module after `E248` step 4, `E248`'s last, so one writer holds the file at a time* |
| how the fixture takes a row | not stated | `gj-run` passes no argument and inherits the judge's stdin, already read (`lib/evidence/gate-judge.chiral:135-137`). `gj-run-argv` under `/bin/sh -c 'exec "$0" <"$1"'` hands a child a file as stdin (`prog/gate-linear-record.chiral:80`), and `gj-write-path` writes it (`gate-judge.chiral:374-375`) | constrains: the judge writes each row's input file from the pin and runs the fixture once per row. ⚑ *Audit 2026-10-15: the precedent's script is `exec "$0" <"$1" >/dev/null`; this judge reads the fixture's stdout, so its script drops `>/dev/null`* |
| the laws' samples | the limb-maximum samples leave (`K56.md:490-491`) | §7's four samples were `sx`, `sy` (every limb at 2^26 − 1), `sz` and `sw` (`k56-revisit/gen.sh`). This run dropped `sy`, read commutativity over (`sx`,`sz`), (`sz`,`sw`), (`sx`,`sw`), (`sw`,`sx`) and associativity over (`sx`,`sz`,`sw`), (`sw`,`sx`,`sz`), and re-ran all 29 edits of `mut.sh` on the live module (scratch `e254-spec/meas`, control green): every red set equals §7's (`K56.md:429-455`) | agrees, measured |
| the reach into the kernel | the fixture calls `poly1305-mac`, `f-mul`, `f-final` and the `f5` constructor (Q19, `K56.md:507`) | every def and constructor leaves its module today (`lib/module/loader.chiral:198-212`, GAP-28) | agrees until `enforcement/N54` keeps them; then `E246`'s build or `N54` keeps this gate's reach (§5) |
| `pl-le32`, `(-> Bytes I64 I64)` | `(bits->i64 (zext 64 (load-le 32 bs off)))` (`K56.md:529-534`) | `load-le 32` is `(-> Bytes I64 (Bits 32))` (`docs/elements/specs/E250-byte-order-at-every-load-SPEC.md:186-189`); `zext` takes a literal target above its source (`E245 SPEC:353-362`); the views apply at 64 alone (C8, `:363-364`) | agrees |
| the tag's store | `(store-le (trunc 32 (i64->bits x)))`, a fresh 4-byte cell (`K56.md:540-548`) | a store takes its width from the operand's `Bits w` and returns a fresh `w/8`-byte cell (`E250 SPEC:19-21`, `:198-201`); `trunc 64 32` emits `89 C0` (`docs/elements/specs/E247-bits-n-familys-lowering-width-SPEC.md:219-220`) | agrees |
| `f-block msg base hi` in place | full blocks under `(<=i 16 (- (blen msg) base))` (`:156`); the tail from `pl-last`'s copy at 0 (Q22) | `pl-loop`'s two arms (`:157-161`) are `f-block`'s only callers | agrees |
| the build rule | a `lib/` edit owes it | the compiler's blob (`chirality_blob_file "lib:prog" prog/compiler.prog`, 904,072 B at `ef59df9a`) holds 58 modules, none under `crypto/` or `evidence/`. No step changes the compiler's sources | constrains: each step checks that blob byte-identical before and after, and runs the suite on the promoted binary; no generation and no promotion |
| the rename | p1 to p4, q11 and the needles naming `band`, `bor`, `shr` or `shl` move with `E245` step 2b (`K56.md:591-598`; `E245 SPEC:679-707`) | step 1's mutants hold one such needle, q11's. Step 2 lands after `E245` step 3, through `E248` steps 2 to 4 (`docs/elements/specs/E248-pin-reader-sha-256-that-SPEC.md:128`, `:147`, `:211`), so its needles are written suffixed. q7 and the `k54` control are §7 measurements and no gate mutant: q7 is equivalent at the tag, red at `lp` alone, and `k54` is green on every row | constrains: if step 1 lands before step 2b, step 2b's target gains `tools/test/poly1305.sh`'s q11 needle (§5) |
| phase 31's G3 and M2 | *"G3 stays in both until `N39` lands, since a port keeps its rows"* (Q5, `K56.md:294`) | `crypto-primitives/K16`'s Shape A forbids a second gate over one module and its mutants split across two phases (`docs/arcs/parts/crypto-primitives-K16.md:183-186`), the form `E205` took (E205 SPEC `:134`). `E253` reads it at `crypto/chacha` and retires phase 31's slice 1 at its step 2, the step whose rows read its vectors in place (`docs/elements/specs/E253-chacha20-held-requirements-2-3-SPEC.md` §2 R13, step 2). G3 is §2.5.2's tag over `poly1305-mac` and M2 a mutant of `f-mul` (`tools/test/crypto.sh:43-53`, `:356-357`, `:368-398`), both over this gate's defs. M2 is p9's fold dropped by another needle | constrains: G3 and M2 leave `crypto.sh` at step 2, where V0 reads §2.5.2 in place and convicts p9. They cannot leave at step 1, since §2.5.2 would run nowhere until `pin-open` lands. Phase 31 keeps G4 to G6, the AEAD's, under its number. Q5's sentence yields to the rule; the text is owed (§5) |
| the shared files | not stated | `E253` §2 R1: retyping ChaCha20's entries breaks the AEAD's three calls in `poly1305.chiral` (`:209-210`, `:217-225`, `:245-259`), which are `K58`'s, landing after `E253` and `E246` (`docs/arcs/parts/crypto-primitives-K57.md:264`). This element's edits sit at `:3-9`, `:63-69`, `:135-161` and `:164-179`, and no step here assumes those sites move. `M32` stays in `chacha.chiral` (`K57.md:386-387`). `E253` step 2 also edits `crypto.sh`, at slice 1's lines (`:26-33`, `:94-138`, `:248-311`), apart from step 2's here | constrains: one writer at a time on `poly1305.chiral` and on `crypto.sh`. This gate builds only while `poly1305.chiral` compiles, so an `E253` retype landing before `K58`'s edit reddens phases 31 and 55 alike; R1's revisit settles it, outside this element |

- **Constraints carried into §3:** the chained edits for p1, p8 and p8b; `pin-rows` in step 2; one fixture run per row through a stdin file; the three-sample laws; the blob check in place of generations; q11's needle under the rename; G3 and M2 retired at step 2; one writer on `poly1305.chiral` and on `crypto.sh`; no step on the AEAD's call sites.
- **Refusals:** Q5's *"G3 stays in both until `N39` lands"* (`K56.md:294`), refused under `K16`'s one-gate rule (the phase 31 row above). ⚑ *Audit 2026-10-15: read "none". A settled design call that a SPEC overrides is a refusal; Q5's re-reading is a `revisit` of `K56` against that rule, owed (§5), and step 2's `crypto.sh` edit waits on it (§3).*
- **Prior art.**
  - The method is `docs/decisions/decision-chacha20-second-form.md`'s: libsodium and Wycheproof test by fixed expected outputs and keep no second reference (`:162-172`). HACL\*'s second form earns its place by an equivalence proof, a tier this tree lacks (`:173-177`, FD-49, `records/findings.md:1074`).
  - The read in place is libsodium's: `LOAD32_LE(m + k)` over full blocks, a short block copied into a zeroed buffer first (`SODIUMCHACHA20REF:113-120`, `:165-180`). Bernstein's reference walks the message in place (`POLY1305AES:224-229`). The order is named at every conversion as in HACL\* (FD-141, `records/findings.md:4553`).
  - Queries this run: `grep -n -i 'poly1305' records/findings.md` finds no FD row on an implementation's test set; `grep -c -i wycheproof records/findings.md` returns 0, against two Wycheproof files in `.planning/sources/`.
  - Owed research, unpinned, as the design left it (`K56.md:732-736`):
    - an FD row for `WYCHEPROOFCCP`, and whether it or libsodium's Poly1305 test reaches q2's path;
    - a pin and an FD row for poly1305-donna-32;
    - an FD row for the code lines of `POLY1305AES` and `SODIUMCHACHA20REF`.

## 3. Change plan (ordered, commit-sized)

**Waits and order.** Step 1 waits on nothing: `E208` is built (`docs/elements/ledger.md:479`). Step 2 waits on `E248` step 4, and through it on `E248` steps 2 and 3, `E245` steps 2 to 4 and `E247` steps 2 and 3. Step 3 waits on step 2, on `E245` steps 1 to 4, on `E247` steps 1 to 3, and on `E250` steps 1 to 3. `E250` step 2 waits on `E248` step 4 and step 3 on `E176`'s routine commit and its naming form (`E250 SPEC:150-170`). No load lowers before its guard, so step 3 lands whole after `E250` step 3, with no interim read (`K56.md:613-620`).

**The files.**
- New: `tools/test/poly1305.sh` (the front end), `prog/gate-poly1305.chiral` (the judge, entry `gate-poly1305-main`) and `tools/test/samples/e254_poly1305_fixture.chiral` (the fixture, entry `e254_poly1305_fixture-main`).
- The fixture imports `crypto/poly1305`, `evidence/pin-text` for `pin-hex`, and `evidence/gate-judge` for `gj-stdin-lines`. It asserts nothing.
- The judge imports no crypto module, as `gate-shamir`'s does not.
- None of the three applies `band`, `bor`, `bxor`, `shl`, `shr` or `sar`. Hex is cut with `/` and `%`, so `E245` step 2b's rename never reaches them (the `pin-text` precedent, `E248 SPEC:112-115`).

**The mutant builds.**
- Each mutant's fixture blob is `judge_blob` over the mutant's scratch `lib/` as `JB_LIB` (`tools/test/judge.sh:35-39`), compiled by `$CC`.
- Each edit is `gate-judge.sh`'s `edit`, refused unless its needle matches once and the file changed.
- A refused edit hands in the base source as the mutant's, which the judge reads red (`shamir.sh:66-83`).
- A chained mutant (p1, p8, p8b) applies its links in the order its row lists them, on one scratch copy. Any refused link hands in the base source whole, never a partly edited copy.

### Step 1: the law gate. Waits on nothing
- **Target:** the three new files; `tools/test/run-tests.sh`, the line
  `run_phase 55 "Poly1305's vectors, laws and mutants (E254)"   poly1305.sh`
  after the highest phase line present (`run_phase 50`, `:401`, at `ef59df9a`; ⚑ *audit 2026-10-15: read `:402`*).
  The registration witness reads the line (`run-tests.sh:404-440`), as E248
  step 1 landed with no table row (`7c3b9a76`).
- **Change:**
  - **The fixture on stdin `laws`** prints one line per evaluation, `f <label> l0 l1 l2 l3 l4`, the limbs `f-final` returns:
    - `l130`: `(f-mul (f5 0 0 8192 0 0) (f5 0 0 8192 0 0))`, 2^65 · 2^65;
    - `lp`: `(f5 67108859 67108863 67108863 67108863 67108863)`, p;
    - `l2e130b`: `(f5 67108863 67108864 67108863 67108863 67108863)`, 2^130 + 2^26 − 1;
    - commutativity, both orders, over (`sx`,`sz`), (`sz`,`sw`), (`sx`,`sw`);
    - associativity, both groupings, over (`sx`,`sz`,`sw`) and (`sw`,`sx`,`sz`);
    - the identity, `(f-mul a (f5 1 0 0 0 0))` beside `a`, for `sx`, `sz` and `sw`.

    The samples are declared in the fixture: `sx` = `(f5 41094233 2093341 66012011 3301977 50331647)`, `sz` = `(f5 12345678 54321 33554432 1 65535999)`, `sw` = `(f5 7 67108862 20000000 40000000 60000000)`, §7's less `sy`.
  - **The judge** runs the fixture under `gj-run-argv` with a stdin file it writes. Each law's expected value is `pv-meaning`. It holds the rows and mutant rows below and tallies with `gj-tally`.
  - **The front end** builds the base fixture and step 1's fourteen mutants, then the judge, which it runs last (`shamir.sh`'s shape).
- **Rows:**

  | row | checks | expected |
  |---|---|---|
  | T0 | the base laws run's shape: exit 0, stderr empty, every label once | as stated |
  | L1 | each commutativity pair's two lines are equal | equal |
  | L2 | each associativity triple's two lines are equal | equal |
  | L3 | each identity pair's two lines are equal | equal |
  | E1 | 2^130 ≡ 5, `l130` | `5 0 0 0 0` |
  | E2 | `f-final(p) = 0`, `lp` | `0 0 0 0 0` |
  | E3 | `f-final(2^130 + 2^26 − 1) = 2^26 + 4`, `l2e130b` | `4 1 0 0 0` |

  T0 is the base run's alone. A mutant's red set is read over L1 to L3 and E1 to E3 (and from step 2 also V0 to V11, from step 3 K1).
- **Mutants**, needles at `ef59df9a`, each red set measured and pinned whole:

  | mutant | edit | red |
  |---|---|---|
  | p5 | `(case (<i g4 67108864)` to `(case (<=i 67108864 g4)` | E1 E2 E3 |
  | p6 | `(case (<i g4 67108864)` to `(case (<=i g4 67108864)` | E2 |
  | p7 | `(* 5 (* h1 r4))` to `(* 4 (* h1 r4))` | L1 L2 |
  | p8 | the ten `(* 5 (* hX rY))` of `:87-94` to `(* 4 …)`, and `(w5 (* 5 c4))` to `(w5 (* 4 c4))`, eleven edits | E1 |
  | p8b | p8's eleven, `(d0 (+ a0 (* 5 c5)))` to `(d0 (+ a0 (* 4 c5)))`, `(g0 (+ e0 5))` to `(g0 (+ e0 4))` | E1 E2 E3 |
  | p9 | `(w5 (* 5 c4))` to `(w5 0)`, M2's fold | E1 L2 |
  | q1 | `(d0 (+ a0 (* 5 c5)))` to `(d0 a0)` | E3 |
  | q2 | `(d1 (+ a1 c6))` to `(d1 a1)` | E3 |
  | q3 | `(g1 (+ e1 k0))` to `(g1 e1)` | E2 |
  | q4 | `(g0 (+ e0 5))` to `(g0 (+ e0 4))` | E2 |
  | q5 | `(v1 (+ u1 c5))` to `(v1 u1)` | L2 |
  | q6 | `(b2 (+ h2 c2))` to `(b2 h2)` | E3 |
  | q10 | `(g4 (+ e4 k3))` to `(g4 e4)` | E2 |
  | q11 | `(c5 (shr b4 26)) (a4 (band b4 M26))` to `(c5 (shr b4 27)) (a4 (band b4 M26))`, suffixed if `E245` step 2b has landed | E3 |

  Each mutant row asserts the mutant's source differs from the base's.
- **Build:** the compiler blob byte-identical before and after (the file
  `cmp`, each side checked non-empty first); the suite on the promoted binary.
- **Size:** M: the fixture about 90 lines, the judge 250, the front end 90.

### Step 2: the twelve RFC rows read in place, and `pin-rows`. Waits on `E248` step 4
- **Target:**
  - `lib/evidence/pin-text.chiral`: `pin-rows (-> PinLines I64 I64 PinBytesR)`, after `pin-colon`.
  - `prog/gate-pin.chiral` and `tools/test/pin.sh`: its row and mutant, in phase 50's step-1 form (`E248 SPEC:116-126`).
  - The three files of step 1.
  - `tools/test/crypto.sh`: G3 and M2, after `E253` step 2's edit to the same file or before it, never beside it, and after the `K56` Q5 revisit (§5). If the revisit holds Q5, G3 and M2 stay, step 2 touches no `crypto.sh` line, and phase 31's expected rows after step 2 are today's.
- **Change:**
  - **`pin-rows`** reads a span of bare spaced rows, `   02 00 … 00`. Each trimmed line is up to sixteen pairs at stride 3 apart by spaces, through `pt-strided` at start 0, as `pt-dump-go` reads its own after the offset. A line with no pair is `pw-width`, and a span with none `pw-none`, the arms `pin-dump` returns.
  - **The judge** opens `RFC8439` by `pin-open` with the `.meta`'s `sha256` line (`25bef70f…324c`, `.planning/sources/RFC8439.meta:5`). It reads each row's key, message and tag, writes `mac <label> <key hex> <message hex>` to a stdin file, and runs the fixture once per row. Each expected tag is `pin-expect` under `pin-prov`, rank 2.
  - **The fixture on stdin `mac`** prints `tag <label> <32 hex>`, the `poly1305-mac` of the line's key and message.
  - **The front end** hands in `rfc` and `rfc-meta`, the pin lines as `rfc-line <label> <part> <lo> <hi>`, and step 2's nine mutants. Step 1's fourteen run against the twelve rows as well.
  - **`crypto.sh`** drops G3 and M2 in the same commit:
    - their header lines (`:43-44`, `:50-53`);
    - the slice-2 fixture's `t252` line and the defs only it reads (`:212`), with one closing paren of its `let` chain;
    - §2.5.2's transcribed vector (`:319-320`) and `WANT252` (`:335`);
    - G3's capture (`:351`), its row (`:356-357`) and M2's block (`:368-398`).

    ⚑ *Audit 2026-10-15: read `:319-335` and `:351-357`, spans that hold §2.8.2's `V282CT`, `V282TAG` and `WANT282` (`:322-333`, `:336`) and G4 to G6's captures (`:352-354`), which stay.*

    It keeps G4 to G6 and their vectors. The `run_phase 31` line keeps its number, and its title names the AEAD alone, after `E253` step 2's rename to Poly1305 and the AEAD (`E253 SPEC` step 2).
- **Rows**, every tag compared on all 16 bytes, the reader named per part:

  | row | vector | key, r then s | message | tag |
  |---|---|---|---|---|
  | V0 | §2.5.2 | colon `:916`, colon `:912` | dump `:923-925` | colon `:973` |
  | V1 | A.3 #1 | dump `:1990-1991` | dump `:1994-1997` | dump `:2000` |
  | V2 | A.3 #2 | dump `:2006-2007` | dump `:2024-2047` | dump `:2050` |
  | V3 | A.3 #3 | dump `:2056-2057` | dump `:2080-2103` | dump `:2106` |
  | V4 | A.3 #4 | dump `:2139-2140` | dump `:2143-2150` | dump `:2153` |
  | V5 | A.3 #5, the select edge vector | rows `:2160`, `:2162` | rows `:2164` | rows `:2166` |
  | V6 | A.3 #6 | rows `:2171`, `:2173` | rows `:2175` | rows `:2177` |
  | V7 | A.3 #7 | rows `:2195`, `:2197` | rows `:2199-2201` | rows `:2203` |
  | V8 | A.3 #8 | rows `:2209`, `:2211` | rows `:2213-2215` | rows `:2217` |
  | V9 | A.3 #9 | rows `:2223`, `:2225` | rows `:2227` | rows `:2229` |
  | V10 | A.3 #10 | rows `:2251`, `:2253` | rows `:2255-2258` | rows `:2260` |
  | V11 | A.3 #11 | rows `:2266`, `:2268` | rows `:2270-2272` | rows `:2274` |

  The message lengths are 34, 64, 375, 375 and 127 bytes for V0 to V4, then
  16, 16, 48, 48, 16, 64 and 48. P0: `pin-open` on `RFC8439` is `pin-ok`, the
  rows' precondition. In phase 50, T10: `pin-rows` over `RFC8439:2199-2201`
  reads 48 bytes, the span's hex less its spaces under the judge's own
  normalizer (`pv-meaning`).
- **Mutants:**
  - Phase 50: M-ROWS, `pin-rows`' separator skip off by one, red T10 alone.
  - Phase 55, the nine joining, needles as they read once `E245` step 2b has landed:

    | mutant | edit | red |
    |---|---|---|
    | p1 | `(bandi (unpack-u32 key N) M)` to `(unpack-u32 key N)` at N = 0, 4, 8, 12, four edits (`:65-68`) | V0 V3 V4 |
    | p2 | `(x1 (+ (+ w1 (unpack-u32 key 20)) (shri x0 32)))` to `(x1 (+ w1 (unpack-u32 key 20)))` | V4 V6 |
    | p3 | `(x2 (+ (+ w2 (unpack-u32 key 24)) (shri x1 32)))` to `(x2 (+ w2 (unpack-u32 key 24)))` | V0 V6 |
    | p4 | `(x3 (+ (+ w3 (unpack-u32 key 28)) (shri x2 32)))` to `(x3 (+ w3 (unpack-u32 key 28)))` | V0 V4 V6 |
    | p10 | `16777216)) r)` to `0)) r)` | V0 V3 V4 V5 V7 V8 V10 V11 |
    | p11 | `(bcat (pl-b1 1) (pl-zeros` to `(bcat (pl-b1 0) (pl-zeros` | V0 V3 V4 |
    | p12 | `(pl-tag (f-final (pl-loop (f5 0 0 0 0 0) (clamp-r key) msg 0)) key)))` to `(bslice (pl-tag (f-final (pl-loop (f5 0 0 0 0 0) (clamp-r key) msg 0)) key) 0 8)))` (`:185`; ⚑ *audit 2026-10-15: the row named no needle*) | V0 to V11 |
    | r1 | `(unpack-u32 blk 12)` to `(unpack-u32 blk 8)` | V0 V3 V4 V10 V11 |
    | r4 | `(f-block (bslice msg base (+ base 16))` to `(f-block (bslice msg (+ base 4) (+ base 20))` | V0 V3 to V11 |

  - Step 1's fourteen gain their vector rows:

    | mutant | red |
    |---|---|
    | p5 | V0 to V11, E1 E2 E3 |
    | p6 | V5 E2 |
    | p7 | V0 V3 V4 L1 L2 |
    | p8 | V0 V3 V4 V7 V8 V10 V11 E1 |
    | p8b | V0 V3 V4 V5 V7 V8 V10 V11 E1 E2 E3 |
    | p9 | V0 V3 V4 V7 V8 V10 V11 L2 E1 |
    | q1 | V11 E3 |
    | q2 | E3 alone |
    | q3, q4, q10 | V5 E2 |
    | q5 | V0 V3 V4 V8 V10 V11 L2 |
    | q6 | V8 V10 V11 E3 |
    | q11 | V11 E3 |

    These are §7's measured sets and §9's r1 and r4 (`K56.md:429-455`, `:697-700`), restricted to this gate's rows. V5 alone among the vectors convicts p6, q3, q4 and q10, and E3 alone convicts q2.
- **Build:** as step 1.
- **Size:** M: `pin-rows` about 20 lines, phase 50's row and mutant 30, the judge's next 150, the fixture's next 30.

### Step 3: the words at `Bits 32`, the read in place, the short key. Waits on `E250` step 3
- **Target:** `lib/crypto/poly1305.chiral`: the header (`:3-9`), new `pl-le32` before `f-load4`, `clamp-r` (`:63-69`), `f-block` and its comment (`:135-139`), `pl-loop`'s two arms (`:157-161`), `pl-tag` (`:167-179`). The judge, the fixture and the front end.
- **Change:**
  - **The new def:** `(def pl-le32 (-> Bytes I64 I64) (lam (bs off) (bits->i64 (zext 64 (load-le 32 bs off)))))`.
  - **`clamp-r`** reads `(pl-le32 key 0)` to `(pl-le32 key 12)` under its `I64` masks.
  - **`f-block`** becomes `(-> Bytes I64 I64 F)`, `(lam (msg base hi) (f-load4 (pl-le32 msg base) (pl-le32 msg (+ base 4)) (pl-le32 msg (+ base 8)) (pl-le32 msg (+ base 12)) hi))`.
  - **`pl-loop`**: the full-block arm calls `(f-mul (f-add h (f-block msg base 16777216)) r)` on one line, and the tail arm `(f-block (pl-last msg base) 0 0)`.
  - **`pl-tag`**: the four reads at 16, 20, 24 and 28 go through `pl-le32`. The four stores are `(store-le (trunc 32 (i64->bits xN)))` joined by `bcat`, so `:178-179`'s four `M32` masks go, and `:170-173`'s four stay.
  - **The header**: word reads through `load-le 32`; a key under 32 bytes ends the program through `E176`'s routine at the first word past its end.
  - **What stays:** `unpack-u32` and `pack-u32` remain prelude externs, and `pack-u32` still serves `pl-b1` (`:34`) and `le-u64`.
- **Rows:** K1: `poly1305-mac` on V0's key less its last byte, 31 bytes, and V0's message, run alone.
  - **Expected:** the run ends through `E176`'s routine, with its status and line in the form `E176`'s SPEC fixes for a `load-le 32` site (`E250 SPEC:259-283`), and with no `tag` line.
  - **Where it ends:** `clamp-r` reads bytes 0 to 15 and `pl-tag`'s reads at 16 to 24 stay inside, so the first read past the end is `pl-tag`'s at 28. Where `E176`'s form names the site, the row reads that site.
  - **The other rows:** V0 to V11 and L1 to E3 read as in step 2, since the kernel computes the same function at every 32-byte key.
- **Mutants:**
  - Re-pointed to the moved lines, each matching once:
    - p1: `(bandi (pl-le32 key N) M)`;
    - p2 to p4: `(pl-le32 key 20)`, `24`, `28` in their `x` lines;
    - r1: `(pl-le32 msg (+ base 12))` to `(+ base 8)`;
    - r4: `(f-block msg base 16777216)` to `(f-block msg (+ base 4) 16777216)`.

    p10's needle `16777216)) r)` matches the moved arm once.
  - Joining: r5, `pl-tag`'s `(pl-le32 key 28)` to `(unpack-u32 key 28)`, red K1 alone: today's unguarded read gives a tag (`lib/lowering/tal/bytes.chiral:225-243`).
  - Re-measured and pinned on the moved form:
    - r1: by form, the same set;
    - r4: by form, V0, V1 and V3 to V11, A.3 #1 joining because its last full block ends its 64-byte message and the load at `base + 16` passes the end (`K56.md:703-706`).

    Every other set holds, and K1 stays green under each, since each still ends at a `load-le 32`.
- **Measured by hand, recorded in the commit:** the per-block `heap-allocated` delta at N against 2N blocks, `K20` decision 2's method (`docs/arcs/parts/crypto-primitives-K20.md:204`), reads 144 B where `:55` reads 168 B. The pinned row is `K20`'s.
- **Build:** as step 1. The guard's code is twelve sites at 29 B, 348 B by form (`E250 SPEC:114`).
- **Size:** M: about 25 kernel lines and one two-line def (`K56.md:621-625`), the judge's K1 about 40 lines, eight needles re-pointed and one added.

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same
> blob until two consecutive agree, a non-empty check before every `cmp`, a stop
> at `C4`. A comment-only edit counts.
>
> ⚑ *Audit 2026-10-15: the rule's generations run "when the compiler's own
> sources changed" (`docs/definitions/working-discipline.md:23`). This element's
> `lib/` and `prog/` files sit outside `prog/compiler.prog`'s import closure,
> re-walked from `lowering/compile-all` at `db7619ed` with no module under
> `crypto/` or `evidence/`, so each step reads the rule as §2 states it: the
> blob `cmp`, each side non-empty, and the suite on the promoted binary, the
> form `E208` took (`E208 SPEC:956`). A step that finds the closure changed
> owes the full rule.*

## 4. Conformance gate

- **Baseline:** phase 31 runs G3, §2.5.2's tag, and M2 alone on Poly1305
  (`tools/test/crypto.sh:356-357`, `:368-398`). Under p6 and q2 the module's
  tags change and phase 31 stays green (`K56.md:434`, `:445`). Phase 55 does
  not exist. ⚑ *Audit 2026-10-15: by §7's sets (`K56.md:429-455`), eight of
  step 1's fourteen are red at no row phase 31 runs, §2.5.2 and §2.8.2: p6,
  q2, q3, q4 and q10 (A.3 #5 or an edge row alone), and q1, q6 and q11 (A.3
  #8, #10, #11). Step 1 ships those eight convicted, and changes no line of
  `lib/`.*
- **Expected:**
  - After step 1: phase 55 green on T0, L1 to L3 and E1 to E3, its fourteen mutants each red at exactly its pinned set.
  - After step 2: P0 and V0 to V11 join, and twenty-three mutants are pinned; phase 50 gains T10 and M-ROWS; phase 31 green on G4 to G6 alone, G3 and M2 gone from `crypto.sh`.
  - After step 3: K1 and r5 join, twenty-four mutants, every V and law row unchanged, and phase 31 green on G4 to G6 as after step 2.
- **Named phase:** 55, `run_phase 55 "Poly1305's vectors, laws and mutants (E254)"   poly1305.sh`. Phases 46 to 53 are claimed (46 `E243`, 47 `E245`, 48 `E244`, 49 `E247`, 50 `E248`, 51 `E250`, 52 `E251`, 53 `E252`; `docs/elements/specs/E251-keccak-state-map-keccak-f-SPEC.md:162`, `E252-range-guard-range-guard-lim-SPEC.md:317`). 54 is `E253`'s (`docs/elements/specs/E253-chacha20-held-requirements-2-3-SPEC.md` §2 R14). Phase 31 is no home for this gate: its rows are shell, and `enforcement/N39` ports them under its number (`docs/arcs/enforcement-arc.md:593`).
- **Mutants:**
  - Twenty-four are run, each red at its whole set: p1 to p12, p8b, q1 to q6, q10, q11, r1, r4 and r5.
  - The catalog's survivors are here with their rows:
    - p6, the select boundary, at A.3 #5 (V5) and `f-final(p) = 0` (E2);
    - q2, the second pass's carry, at the 2^130 + 2^26 − 1 edge (E3) alone;
    - p8, the uniform weight, at 2^130 ≡ 5 (E1) among the laws, where L1 and L2 hold.
  - M-ROWS is run in phase 50.
- **Done when:** `tools/test/run-tests.sh` prints phase 55 green with every
  row above and twenty-four mutant rows each matching its pinned red set,
  phases 31 and 50 green, and the compiler blob byte-identical to its
  pre-step `cmp` side.

## 5. Residue and links

- **Deliberately unbuilt:**
  - A.4, p13, p14: `E246`'s vector check (Q21), with p14 owed a line in its list (`K56.md:509`).
  - §2.8.2 and G4 to G6: `crypto-primitives/K58` and `enforcement/N39`.
  - The masked select: `crypto-primitives/K54`. LIM-29 (`records/lenses/limits.md:397`) stays a named limit, and this gate judges no timing.
  - The limb bound: LIM-21, a named limit (Q9).
  - The allocation row: `crypto-primitives/K20`'s gate; the 144 B are `emitted-speed/X1` to `X3`'s.
  - The bound: FD-102, OPEN (Q12).
  - q7 and the `k54` control: §7 measurements, kept out of the gate.
  - `xq2`: the author's batch, as a minted vector.
  - Phase 31 after step 2: G4 to G6 and no run mutant, once `E253` takes M1 and this element M2. `K58`'s gate owns those rows and their mutants (`docs/arcs/parts/crypto-primitives-K58.md:538`), and `enforcement/N39` ports what is left.
  - The AEAD's defs share `crypto/poly1305` with this gate's (`:187-259`). Read at module grain, the one-gate rule puts `K58`'s rows over the same module; `K58`'s design owes that reading, or the AEAD its own module.
- **Owed elsewhere, as text, none written by this run:**
  - `docs/arcs/parts/crypto-primitives-K20.md:55`: 144 B per block once step 3 lands.
  - `docs/arcs/parts/crypto-primitives-K58.md`:
    - `:255` and `:538` give `pl-otk`'s two mutants to `K56`'s group under A.4. They are `E246`'s (`K56.md:509`).
    - `:253` and `:258` read `K56` and `K24` blocked on `:707` and `:700`. `K56` is `E254`, specced, and `K24` is `E248`.
    - `K58` holds §2.8.2's tag, which left this row (`K56.md:173`).
    - The queue's owed `K58` revisit (`le-u64` to `store-le 64`) stands beside these.
  - `docs/arcs/parts/crypto-primitives-K56.md:294`, Q5: *"G3 stays in both until `N39` lands"*, a `revisit` of `K56` against `K16`'s one-gate rule (`K16.md:183-186`) as `E253` R13 reads it, the trigger. Its verdict settles step 2's `crypto.sh` edit (§3). It also owes the rule's grain: at module grain phase 31's G4 to G6 sit over `crypto/poly1305` too (the AEAD line below). `E253`'s §5 names the same text. ⚑ *Audit 2026-10-15: read as a text edit*
  - `enforcement/N39` (`docs/arcs/enforcement-arc.md:593`): after this step 2 and `E253`'s, phase 31 holds G4 to G6 alone.
  - `docs/elements/specs/E245-spelled-width-family-bits-n-SPEC.md:680-685`, step 2b's target: `tools/test/poly1305.sh`'s q11 needle, if step 1 lands first.
  - `docs/elements/specs/E248-pin-reader-sha-256-that-SPEC.md`:
    - §5's deliberately-unbuilt line (`:285-286`): `pin-rows`, the bare spaced rows of `RFC8439:2159-2274`, beside E220's three formats, as this element's, landing at its step 2 with T10 and M-ROWS in phase 50. ⚑ *Audit 2026-10-15: read "§1 and step 1's parser list, and the catalog row's eight format parsers"; those list `E248`'s deliverable, and `E248` builds no format one consumer's pin alone needs (`:37`)*;
    - §5's consumer list (`:297`) names `K56` for `E254`.
  - `enforcement/N54`'s consumers (`docs/arcs/enforcement-arc.md:608`): this gate's reach into `poly1305-mac`, `f-mul`, `f-final` and `f5` (Q19).
  - `E246`'s build: the same reach, if it lands first.
  - `E253`'s SPEC: this element writes `poly1305.chiral` at `:3-9`, `:63-69` and `:135-179`. `E253`'s retype, if it lands before `K58`'s edit, leaves `:210`, `:222` and `:253` uncompiled and reddens phases 31 and 55.
- **Follow-on:** `E176` (its SPEC fixes K1's expected line), `E245`, `E247`, `E248`, `E250` (the waits); `E246`; `E253`; roster rows `crypto-primitives/K54`, `K58`, `K20`, `enforcement/N39`, `N54`.
- **Related:** [[arcs/parts/crypto-primitives-K56]], [[arcs/crypto-primitives-arc]],
  [[elements/specs/E205-keccak-p-1600-nr-five-SPEC]], [[elements/specs/E220-shamir-over-gf-256-held-SPEC]],
  [[elements/specs/E248-pin-reader-sha-256-that-SPEC]], [[elements/specs/E250-byte-order-at-every-load-SPEC]],
  [[decisions/decision-chacha20-second-form]], [[decisions/decision-pin-digest]],
  [[definitions/testing-floors]], [[records/findings]] FD-49, FD-102, FD-141.

Every `E#` named here is minted.

## 6. SPEC audit, 2026-10-15

Read against the bundle (`tools/pack/pack.py E254 --audit spec`) and the tree at
`db7619ed`, whose `lib/crypto/poly1305.chiral`, `lib/evidence/pin-text.chiral`,
`lib/evidence/gate-judge.chiral` and `tools/test/crypto.sh` are unchanged since
`ef59df9a`.

**Verdict per step.**
- **Step 1: PASS.** It adds three files and one `run_phase` line and edits no
  line of `lib/`. Eight of its fourteen mutants are convicted nowhere phase 31
  reaches (§4's baseline note), so the law gate earns its keep alone. Every
  red set in its table equals `K56.md:429-455` read through the row map
  (`lp` to E2, `l2e130b` to E3, `l130` to E1).
- **Step 2: PASS, with a wait added.** The twelve rows' line numbers open on
  `RFC8439.txt` as the table states, the message lengths sum as stated, and
  `.meta:5` carries the digest. §2.5.2's key reads from `:916` (r) and `:912`
  (s), each a colon run that is its line's last word; `:908-909` split a byte
  at the line end, as §2 says. The A.3 #5 to #11 rows are upper-case hex,
  which `pt-hexv`'s fold already reads (`pin-text.chiral:126`). Its `crypto.sh`
  edit waits on the `K56` Q5 revisit.
- **Step 3: PASS.** Its waits and its K1 reasoning hold: with 31 bytes,
  `pl-tag`'s read at 24 ends at byte 27 and the read at 28 is the first past
  the end. K1's expected line is `E176`'s to fix, named as a wait.

**FIX (applied in place, each marked ⚑ above).**
1. §2, the rows read in place: "the six" and "a seventh step-1 reader" read
   against seven built (`pin-text.chiral:22-30`); ownership cited to
   `E248 SPEC:37`, `:285-286`.
2. §2, the mutant edit: the chain's departure from one edit per mutant stated
   with its ground, and the needle counts recorded.
3. §2, the fixture's stdin: the precedent's `>/dev/null`, dropped here.
4. §2, Refusals: Q5's override recorded as a refusal, where it read "none".
5. §3, step 1: `run_phase 50` is `:401`, not `:402`.
6. §3, the mutant builds: a refused link in a chain hands in the base whole.
7. §3, step 2: `crypto.sh`'s spans narrowed to G3's and M2's lines;
   `:319-335` and `:351-357` held §2.8.2's vectors and G4 to G6's captures.
8. §3, step 2: p12 had no needle; it has `:185`'s.
9. §3, the build rule: the blockquote's generations reconciled with the steps'
   blob `cmp`, by `working-discipline.md:23` and `E208 SPEC:956`.
10. §4, baseline: the eight step-1 mutants phase 31 misses.
11. §5: the `E248` owed text moved from its deliverable lists to its
    deliberately-unbuilt line; the Q5 text edit restated as a `revisit`.

**The G3 and M2 retirement.** The SPEC is right that a constraint forces it
only if `K16`'s rule binds at this grain. `K16.md:183-186` forbids a second
gate over one module, and phase 31's G4 to G6 also sit over
`crypto/poly1305`, so a module-grain reading retires them too, and a
def-grain reading is not what `K16` wrote. That is a reading of a settled
design call, which belongs to `revisit` of `K56` Q5, not to this SPEC. It is
not author-tier on its face: the revisit settles it by `K16` and `E253` R13 or
hands the grain to the author. The SPEC now carries both outcomes, so the
revisit gates one edit in step 2 and nothing in steps 1 or 3.

**Not re-measured here.** The blob's size (904,072 B) and module count (58):
the closure was re-walked from `lowering/compile-all`'s imports and holds no
module under `crypto/` or `evidence/`, and no blob was built. §7's red sets
over three samples (`e254-spec/meas`): taken as the SPEC run's measurement.

**Prior art.** No new fork: the method, the read in place and the
order-at-every-conversion are the SPEC's cited rows (FD-49, FD-141). The owed
research in §2 stands as the design left it.
