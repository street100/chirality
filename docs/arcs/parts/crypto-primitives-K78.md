---
row: crypto-primitives/K78
arc: crypto-primitives
title: `chacha-block` refuses by returning an empty `Bytes` where a block is 64 bytes (`lib/crypto/chacha.chiral:148-155`), so its result length is 64 or 0 and every caller must re-derive which (PRB-115, `lib/crypto/poly1305.chiral:214`; `pl-otk` at `:210` slices 32 bytes from it). The refusal becomes a typed value, a sum whose good arm is the block, per [[pattern-boundary-sums]]; callers match on it
kind: primitive
origin: new
req: 3
status: draft
updated: 2026-11-22
---

# crypto-primitives/K78: `chacha-block` refuses by returning an empty `Bytes` where a block is 64 bytes (`lib/crypto/chacha.chiral:148-155`), so its result length is 64 or 0 and every caller must re-derive which (PRB-115, `lib/crypto/poly1305.chiral:214`; `pl-otk` at `:210` slices 32 bytes from it).

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** no caller of ChaCha20's block function learns whether it got a
  block by comparing a length. Either the block function refuses nothing, or its
  refusal is a value the caller cases on.
- **Serves:** requirement 3 of [[arcs/crypto-primitives-arc]], "Correctness is
  checked by laws and by a differential, beside the vectors", as the row's `req`
  cell gives it. The typed entry it rests on is requirement 2's.
- **Goal:** [[goals/own-web]], condition 4.
- **Registered from:** `records/author-calls.md:813`, whose ruling widened
  `lowering-and-emit/LE77` to open this row (`docs/arcs/parts/lowering-and-emit-LE77.md:414`),
  and `:816`, the lowering lane's second ruling the dispatch names.

## 2. What the tree holds

Read 2026-11-22 against the working tree. No probe was built. The refusal's
behaviour at HEAD was measured by PRB-115's fix (`records/lenses/problems.md:1622`).

- **Bank:** [[banks/effect-and-alarm]] §4 (`docs/banks/effect-and-alarm.md:354-362`)
  separates an ordinary alternate return from a divergence. A stream that would
  wrap is an alternate return. A record forged around a short buffer is a broken
  invariant. No shard of [[banks/attack-position]] covers a keystream block, and
  this row designs no new primitive, so no position sweep runs here. ChaCha20's
  position is `K57`'s to declare (requirement 7).
- **The rule:** [[pattern-boundary-sums]] retypes a classification as a closed sum
  *at the boundary*, "never ... a downstream re-check" (`docs/definitions/pattern-boundary-sums.md:10-13`).
  Parsing yields a value that carries the evidence (`:15-17`). A bound is a
  refinement and a which-of-N is a sum (`:73-75`).

### What `chacha-block` refuses today

`cc-args-ok` (`lib/crypto/chacha.chiral:55-59`) holds for a 32-byte key, a 12-byte
nonce and a counter in `[0, 2^32)`. `chacha-block` returns `cc-empty`, the empty
`Bytes` (`:52-53`), when that test fails (`:148-155`), and 64 bytes otherwise
(`st-bytes`, sixteen `pack-u32`, `:137-146`). The header states the contract
(`:3-13`). Three input classes are refused: a key length other than 32, a nonce
length other than 12, and a counter outside `[0, 2^32)`.

### The caller census

`grep -rn chacha-block` over `*.chiral`, `*.prog` and `*.sh`, whole tree, 2026-11-22:
two files under `lib/`, two under `tools/`, none under `prog/`.

| # | caller | where | what it does with a 0-length result |
|---|---|---|---|
| C1 | `cx-blocks`, the stream walk | `lib/crypto/chacha.chiral:185` | re-derives by `(=i (blen ks) 64)` (`:186`). A short block empties the whole stream, `cc-empty` (`:189`), so `chacha-xor` (`:195-197`) answers empty, and its caller must compare `(blen out)` with `(blen msg)` (`:192-194`) |
| C2 | `pl-otk`, the one-time key | `lib/crypto/poly1305.chiral:210` | slices bytes 0 to 32 with no check. Empty never reaches it today: its only callers, `aead-seal` (`:224`) and `aead-open` (`:253`), test `cc-args-ok key nonce 0` first (`:219`, `:247`), and that is the block's own test at counter 0. Each then compares lengths again on `chacha-xor`'s answer (`:223`, `:256`) |
| C3 | phase 31's slice-1 fixture | `tools/test/crypto.sh:137` | prints the block at RFC 8439 §2.3.2's key, nonce and counter 1, which are in range, so no length is read |
| C4 | the kernel bench, two loops | `tools/bench/crypto-kernel.sh:79`, `:251` | reads byte 0 and word 0 of each block at an in-range key and nonce, with no length check. It is no gate |

One planned caller is specced and unbuilt: `E246` step 4's `otk-chacha0` in
`lib/crypto/otk.chiral`, which computes `(bslice (chacha-block key nonce 0) 0 32)`
on `E253`'s typed entry (`docs/elements/specs/E246-one-time-key-key-material-SPEC.md:176-183`,
`:84`).

The bounds census justifies C2's slice as "chacha-block returns 64 bytes"
(`tools/bounds-census/verdicts.tsv:2`; `census.tsv:8`, `unreached`, `hand`). At
HEAD that holds only on the paths C2's guards leave. The def itself returns 0
bytes on a refused input.

### What the specced forms already do to these inputs

| what exists | where | rung | reached by |
|---|---|---|---|
| key and nonce as records made only by parse sums `ChaKeyR` (`kr-ok`, `kr-len`) and `ChaNonceR` (`nr-ok`, `nr-len`), the length tests sitting once in the file | `docs/elements/specs/E253-chacha20-held-requirements-2-3-SPEC.md:194-201` | DESIGNED (SPEC `blocked`, `:6`) | step 1 |
| `chacha-block (-> ChaKey ChaNonce (refine I64 (>= 0) (< 4294967296)) Bytes)` with "the run-time test gone" | E253 SPEC `:205-208` | DESIGNED | step 1; gate rows A1 (`:366`) and N2, an out-of-range counter refused at load (`:368`) |
| `cx-blocks` cases the counter by two literal comparisons, each false arm `(cx-wrap)`, and the true arm applies the block, so the block's counter is proven at the call. `chacha-xor` answers `ChaXorR = cx-ok out \| cx-wrap` | E253 SPEC `:198`, `:209-215`; R3 `:67` | DESIGNED | step 1; S1, S2 (`:371-372`); M-BOUND, M-CTRTEST, M-STEP8 (`:414-415`, `:424`) |
| `pl-otk (-> ChaKey ChaNonce Bytes)`. `aead-seal` and `aead-open` parse where `cc-args-ok` stood and read `cx-ok` and `cx-wrap` where they compared lengths, each refusal returning what it returns today | E253 SPEC `:226-229`, resolution (ii) `:94-103` | DESIGNED, held by R1 (`:65`, `:81-108`) | step 1 |
| a forged record, an importer applying `cha-key` to a short buffer: read through `cc-u32` (zeros past the end) at step 1, and through guarded `load-le 32` ending in `E176`'s fail routine at step 3 | E253 SPEC `:221-225`, `:301-302`, gate rows F1 and F2 (`:309`) | DESIGNED | a named limit until `enforcement/N54` (`records/author-calls.md:708` (a)) |
| `K57`'s design already names this row's delta: "What stays is the typed counter and a refusal the caller cases on in place of an empty `Bytes` it must compare by length" | `docs/arcs/parts/crypto-primitives-K57.md:215` | DESIGNED | E253 |
| the seal's own refusal as a sum in place of empty `Bytes` | `docs/arcs/parts/crypto-primitives-K58.md:432` | DESIGNED | `K58` part 5 |
| the open's single `op-bad` split, a tag failure told from malformed input | `docs/arcs/alarm-response-arc.md:207` | open | `alarm-response/AR21` |
| the forgery bound exported per AEAD | `docs/arcs/alarm-response-arc.md:208` | open | `alarm-response/AR22` |
| `cc-empty`'s body to `(str->bytes "")`, the same value | `docs/arcs/parts/lowering-and-emit-LE94.md:155`, `:507-508` | DESIGNED | `LE94` |

### Which inputs stay refusable after E253

- **At `chacha-block`: none.** A key and nonce reach it only as records the
  parses made at exactly 32 and 12 bytes. A counter outside `[0, 2^32)` does not
  load (N2). Every constructible call returns 64 bytes.
- **At the parses:** a length other than 32 or 12 is `kr-len` or `nr-len`,
  carrying the length it got. This is the boundary, where the classification
  becomes a value.
- **At `chacha-xor`: the counter wrap.** RFC 8439 makes word 12 a 32-bit block
  counter (`RFC8439:384`, `:422-423`) and limits one key and nonce to 2^32 blocks
  (`:405-407`). A stream from counter `ctr` over `len` bytes uses blocks `ctr` to
  `ctr + ⌈len/64⌉ − 1`, so whether the walk passes 2^32 − 1 depends on a run-time
  length and cannot be a type at the entry. It is `cx-wrap`. At counter 1, the
  AEAD's, the bound admits exactly 2^32 − 1 blocks, P_MAX = 274,877,906,880 bytes
  (`RFC8439:1186-1188`, `:1212-1213`; `K57.md:318`).
- **The forged record:** this is no refusal. It breaks the invariant the parse
  establishes, it is reachable only while the constructors stay exported (`:708`
  (a)), and it ends in the fail routine at step 3. It never yields an empty block.

## 3. The delta

Measured against §2, the delta is empty. Every clause of the row is a clause of
`E253` step 1. The refusal leaves `chacha-block` (E253 SPEC `:205-208`) instead of
becoming a sum on it. The re-derivation at C1 becomes a case on the counter
(`:209-213`). The one refusal still reachable, the stream's wrap, is a sum
(`:198`). C2's slice reads a block that is 64 bytes by construction (`:226`), so
the census verdict's text becomes true. The planned `otk-chacha0` is written
against that total block (E246 SPEC `:182`).

Nothing is left for a new element, and `E253`'s SPEC carries every clause
already, so no amendment is owed to it. That differs from `LE92`, whose fold
needed three edits and a `revisit` AMEND of `E323`'s SPEC
(`docs/arcs/lowering-and-emit-arc.md:733`). It matches `unknown-program/UP22`,
"folded into `E359` ... which carries every clause"
(`docs/arcs/unknown-program-arc.md:184`).

**Verdict:** `closed` as a delta, folded into `E253`. The row's element field
reads `E253` and its state follows `E253`'s.

## 4. The shapes

The row's direction, a sum at `chacha-block`, is weighed against the form `E253`
specs. The tree settles the choice: `E253` is specced and audited on this point.
The other shapes are listed so the reason for not taking the row's literal
direction is on record.

### Shape S: a result sum at `chacha-block` over `E253`'s typed inputs
- **Form:** `(data ChaBlockR () (cb-ok (b Bytes)) (cb-refused ...))`, returned by
  the typed block.
- **Costs:** no constructible input reaches `cb-refused`, so C1, C2, `otk-chacha0`,
  the gate fixtures and the bench each case an arm that cannot occur. C2 and
  `otk-chacha0` have no honest value for that arm except another refusal threaded
  into the MAC and the AEAD. No row can convict the arm's body, so it is the gate
  that cannot fail of `docs/definitions/working-discipline.md:97-99`. It
  contradicts E253's A1 ascription (`:366`). It re-checks downstream what the
  parse already decided at the boundary (`pattern-boundary-sums.md:13`).
- **Forbids:** nothing `E253` does not already forbid.

### Shape S′: a result sum at `chacha-block` with `Bytes` entries kept
- **Form:** the block keeps `(-> Bytes Bytes I64 ...)` and returns the sum, so the
  refusal stays reachable and becomes a value.
- **Costs:** it validates at every call where `E253` parses once
  (`pattern-boundary-sums.md:15-17`). Requirement 2's typed entries would not be
  the only entries, the stand-in E253's resolution (iii) names and declines
  (`:104-105`). Recommending it while the typed entry is specced would be the
  weaker interim form with the proper one deferred.
- **Forbids:** the caller's length compare, and nothing at the type.

### Shape T: the block made total, the refusal moved to the boundary (`E253` step 1)
- **Form:** the key and nonce parse into sums at construction, the counter is a
  refinement at the call, `chacha-block` returns its 64 bytes with no test, and
  the stream's wrap is `ChaXorR` (§2).
- **Costs:** nothing beyond `E253` step 1. The forged record stays a named limit
  until `enforcement/N54`.
- **Forbids:** an empty block from any constructible call, a counter outside
  `[0, 2^32)` at load, and a stream reaching block 0 again.

**The tree settles it:** E253 SPEC `:205-215`, from `K57`'s Shape A
(`K57.md:242-247`) and its Q5 (`K57.md:318`).

## 5. The call

- **Chosen:** Shape T, folded into `E253`. A refusal that cannot occur is
  overhead, and here it cannot occur. The only refusal still reachable at run
  time is a which-of-two over a run-time length, and it is already a sum one call
  up, at `chacha-xor`. This applies [[pattern-boundary-sums]] where the boundary
  actually is: the parse (`:10-13`) and the refinement for a bound (`:73-75`).

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Sum at `chacha-block`, or no refusal left to type | RESOLVED: no refusal left to type at the block. The wrap is a sum at the stream | `pattern-boundary-sums.md:10-17`, `:73-75`. E253 SPEC `:205-215` |
| 2 | Own element or fold | RESOLVED: folded into `E253`, with no SPEC amendment | every clause sits in E253 step 1 (§3). Precedent `unknown-program-arc.md:184` |
| 3 | The counter overflow at 2^32 blocks | RESOLVED: `cx-wrap` at `chacha-xor`. At counter 1 it is RFC 8439's P_MAX | `RFC8439:405-407`, `:1186-1188`, `:1212-1213`. `K57.md:318` |
| 4 | A record forged around a short buffer | DEFERRED(`enforcement/N54`) | a broken invariant, not a refusal (`docs/banks/effect-and-alarm.md:354-362`). The fail routine at step 3 (E253 SPEC `:301-302`). `records/author-calls.md:708` (a) |
| 5 | The AEAD seal's empty-`Bytes` refusal | DEFERRED(`crypto-primitives/K58`) | `K58.md:432`. Under E253's resolution (ii) the seal keeps `cc-empty` until then (E253 SPEC `:226-229`) |
| 6 | The open's `op-bad` split and the forgery bound | DEFERRED(`alarm-response/AR21`, `AR22`) | see the seam below |
| 7 | When this lands | DEFERRED(`E253`) | E253 SPEC `blocked` on R1 (`:65`, `:136-139`), and nothing is built before the memopts track finishes |

No NEEDS-AUTHOR.

### The seam with `AR21` and `AR22`

After `E253`, `chacha-block` contributes no failure to the AEAD open. The
chacha-side causes that reach `aead-open` are the parse arms `kr-len` and
`nr-len` (until `K58` moves the open onto typed records, `records/author-calls.md:714`)
and `cx-wrap` on a ciphertext past C_MAX. Each arrives at the open as a value of
`E253`'s sums. The open's own causes are a blob shorter than 16 bytes
(`lib/crypto/poly1305.chiral:247`) and a tag mismatch (`:253`). `AR21` decides
which of these is malformed input and which is a tag failure for `AR6` to count
(`docs/arcs/alarm-response-arc.md:207`). It reads `E253`'s arms and adds none to
them. `AR22` exports `K58`'s failed-verification cap (`:208`), which no line of
`chacha.chiral` touches. Nothing in this row or in `E253` decides either one.

### Prior art

libsodium's reference block computation is `static void chacha20_encrypt_bytes`
(`SODIUMCHACHA20REF:80-82`), so it carries no refusal. Its IETF stream entry types
the counter `uint32_t ic` (`:286-289`) and returns 0 on an empty message
(`:294-296`). Its key and nonce are fixed-size buffers, unchecked
(`SODIUMCHACHA20:109-110`, read by E253 SPEC `:110-111`). The published reference
puts the bound in the input's type and gives the block no failure arm, which is
Shape T. HACL\* proves against a specification derived from the standard
(FD-49, `records/findings.md:1074`). Whether its block function is total over its
typed inputs is from memory and unpinned, so it is owed research. The `FD` row
for the libsodium pins is still owed, unchanged from E253 SPEC `:126-128`. No
claim here rests on it.

## 6. The mint packet

- **Elements:** none. The row folds into `E253` (`crypto-primitives/K57`). The
  roster row's element field reads `E253`, and its state is `folded`, following
  `E253`'s.
- **Mode:** no `revisit` and no SPEC amendment. E253 step 1 carries every clause
  (§3).
- **Band:** none drawn.
- **Catalog row:** none. `E253`'s row stands (`docs/elements/catalog.md:684`).
- **Ledger row:** none. `E253`'s row stands (`docs/elements/ledger.md:506`).
- **Size:** zero lines beyond E253 step 1's (E253 SPEC `:239-242`).
- **Blocking condition:** `E253`'s own: R1's revisit of `K57` (E253 SPEC `:136-139`).
- **Related:** [[arcs/parts/crypto-primitives-K57]], [[arcs/parts/crypto-primitives-K58]],
  [[arcs/parts/crypto-primitives-K55]], [[arcs/parts/lowering-and-emit-LE94]],
  [[pattern-boundary-sums]], [[banks/effect-and-alarm]].
- **Residue for the orchestrating session.**
  - The roster cell reads `designed` / `unminted` after `--start`, and it is
    owed `folded` / `E253`.
  - The bounds census's verdict "chacha-block returns 64 bytes"
    (`tools/bounds-census/verdicts.tsv:2`, `census.tsv:8`) is false of the def at
    HEAD and true after E253 step 1. Its next re-take is `LE94`'s Phase 116 census.
    No row is opened.
  - A sentinel refusal, an in-band empty value the caller must compare, has no
    class in [[bug-classes]]. It is named here for the register.
  - `E253` and `E84` step 7 and `LE94` each edit `lib/crypto/chacha.chiral`.
    `LE94` R7 already reads this row as touching `cc-empty`. Under the fold
    `cc-empty` stays as the stream's accumulator and the seal's interim refusal
    value, so the three serialize at promotion as `LE94` decision 10 states.
