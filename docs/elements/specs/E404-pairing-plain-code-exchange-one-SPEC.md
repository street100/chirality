---
element: E404
slug: pairing-plain-code-exchange-one
title: "**The pairing as a plain code exchange: one short code a person carries, compared once, records each instance's party at the other**"
design: arcs/parts/shrednet-SN24.md
status: audited
updated: 2026-11-22
---

# E404 SPEC: **The pairing as a plain code exchange: one short code a person carries, compared once, records each instance's party at the other**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/shrednet-SN24.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Written text-level on 2026-11-22 at `c9226234`, with builds and probes on hold
on this VM: no compile, probe or `contain.sh` run backs any line here. Every
figure below is either a citation, a reading of source, or a prediction from
reference arithmetic, and every prediction is a measure-first step of §3. No
row is marked measured.

## 1. Deliverable

- **After this runs:** `lib/protocol/shrednet/pairing.chiral` holds the
  pairing's four types, each `CryptoForm`-first at `pairing-crypto-form`
  (`insecure`), and the exchange over them: instance A's `pairing-offer` takes
  a sync code and an instant and answers a linear `PairingOffer`;
  `pairing-offer-code` is the one exit of the code to show; instance B's
  `pairing-claim` takes the typed code, its own key bytes and the payload's `n`
  and answers the payload (the code, a two-byte key length, the key, zeros to
  `n`) beside a linear `PairingClaim`; A's `pairing-check` consumes the offer
  on every arm and answers `pairing-key-refused` (A's own key does not fit the
  answer), `pairing-expired`, `pairing-short`, `pairing-mismatch`, or
  `pairing-paired` with A's `Pairing` and its answer payload; B's `pairing-accept` consumes the claim against the answer and
  answers B's `Pairing`. Both records hold the peer's `Party`, the same seed
  (the sync code, then the two party digests in `mark-digest-cmp` order) and a
  step floor; `pairing-code-at` turns a seed and a step into six digits, and
  `pairing-rotating-check` over a `PairingTable` admits one compare per step
  above the floor and raises the floor on every compare. `pairing-table-add`
  refuses a second pairing for one party's digest. Phase 188
  (`tools/test/pairing.sh`, judged by `prog/gate-pairing.chiral`) holds every
  row the ledger row names and fifteen run mutants.
- **Chosen shape:** Shape A, a carried code with one compare per offer
  (`docs/arcs/parts/shrednet-SN24.md` §5, `:141-144`; decisions 1 to 12 at
  `:148-159`). `records/author-calls.md:666` is `unreviewed`. The exchange is
  the face its option (a) would keep, under which `shrednet/SN34` changes the
  compare, the generator's hash and the index inside this module; options (b)
  and (c) add a string the person compares, which this face lacks (design
  decision 10).
- **Non-goals:** the PAKE, the keyed generator and which construction runs
  (`shrednet/SN34`, `records/author-calls.md:666`); revocation and re-pairing
  (`shrednet/SN26`); the seal over the frame that carries the claim
  (`shrednet/SN30`); binding the pairing to a key (`shrednet/SN33`); the joined
  row a pairing implies, which the subject hands to `E381`'s `hop-table-read`
  (design decision 9); an entropy crossing for the sync code (`E215`); a trusted
  instant (`clock/TI1`); a delay step for the rotating code and a cap on
  failures across offers and steps (§5, `records/findings.md` FD-246 item 5,
  a `revisit` of the design); constant time below the source form (`crypto-primitives/K54`); where
  `tag-eq` lives (`crypto-primitives/K58`). No printed form (catalog row). No
  edit to `lib/crypto/`, `lib/prelude/`, or any sibling shrednet module. No
  compiler change.

## 2. What the code forces

Read at `c9226234` against the pack bundle for `E404`, with narrow greps.

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `lib/protocol/shrednet/` (`E341` Step 2, `E342`, `E385`) | the module loads over `crypto-form` and `mark` (design §6 "Depends on", probe P1) | the directory does not exist; `run_phase 138`, `139` and `174` are absent from `tools/test/run-tests.sh`. `E341`, `E342` and `E385` are SPEC'd and unbuilt | **constrains:** Step 0 refuses to start until all three have landed |
| `E385`'s face, `docs/elements/specs/E385-insecure-mark-values-address-typed-SPEC.md:195-233` | `Party`, `party-of`, the digest, `mark-digest-cmp` (decision 6) | `(data Party ((l CryptoForm)) (party (pm (Mark l))))` at `:201`; `party-of : Bytes -> (Party party-crypto-form)` at `:224-225`; `party-mark` at `:232-233`, `mark-digest-get` at `:228-229`, `mark-digest-bytes` at `:230-231`; `mark-digest-word`, FNV-1a-64's eight bytes little-endian, at `:209-210`; `mark-digest-cmp (0 l) (MarkDigest l) (MarkDigest l) -> Ord` landed in text by revisit SN-25 (`:610`). `party-digest-of` is `E391`'s later addition (`:40`), not `E385`'s | **constrains:** the module reads a party's digest as `mark-digest-get` of `party-mark` (a helper, `pairing-digest`), and the step's eight bytes by `mark-digest-word`, so no second word encoder exists |
| `lib/protocol/apc.chiral:124-130`, `fnv1a`; `E385` §2 (`:60`) | the generator hashes by FNV-1a-64 (decision 6) | `fnv1a` answers a two's-complement `I64`; `E385` moves it to `lib/prelude/fnv1a.chiral` and deletes it from `apc.chiral` | **constrains:** the import is `prelude/fnv1a`, which exists once `E385` lands; the sign clear is `band` with `9223372036854775807` before `%` |
| `lib/crypto/poly1305.chiral:27-31`, `:34-43`, `:232-239` | `pairing-code-same` calls `tag-eq` behind a width guard (decision 3) | `tag-eq` folds 16 index pairs over `pl-at`, which reads 0 past an operand's end; `pl-b1`, `pl-empty` and `pl-zeros` build one byte, the empty bytes and `n` zero bytes | agrees on the compare. **Constrains** the codec: the module builds and copies bytes through `pl-b1`, `pl-at`, `pl-empty` and `pl-zeros` from the import it already takes, so it adds no `bslice` (next row) |
| `records/bounds-census.md:1-11`; `E385` §2 (`:79`), `E391` §2 (`docs/elements/specs/E391-verbs-destinations-payload-reads-ask-SPEC.md:75`) | the claim's reader cuts the code and the key (decision 7) | every `bslice` and `str-sub` in `lib/` and `prog/` owes a census verdict read by Phase 116; the sibling modules add none ("the module and the judge do not") | **constrains:** the reader copies by a fold of `pl-b1` over `pl-at` (`pairing-copy`), total past an operand's end; the six digits are padded by `str-cat`, not cut. Phase 116 gains no row |
| `lib/lowering/x64/elf.chiral:15`, `:45-46`; `lib/prelude/prelude.chiral:103-104` | a key-length field "whose width the SPEC fixes from `E391`'s payload reads" (decision 7) | `pack-u16` writes 2 B little-endian; `unpack-u16` reads at an offset. The largest payload row is 2048 B (`docs/elements/specs/E351-parcel-size-h-per-medium-SPEC.md:22`) | **constrains:** the field is two bytes at offset 6, little-endian; the claim refuses a key of 65536 B or more, unreachable under every row, as the field's own bound |
| `docs/definitions/status-ledger.md:210` (`E242`); `prog/gate-linear-record.chiral:126` | `PairingOffer` and `PairingClaim` linear (catalog row) | a data with a field at quantity 1 is linear and a binder of it at ω or 0 is refused; the sponge `(sp (1 st I64))` is the tree's form for a linear record over plain values; a q1 field in any constructor registers the type, so a binder of it at ω is refused (P17 of Phase 45, `prog/gate-linear-record.chiral:136-137`) | **constrains:** the offer's and the claim's code field is `(1 code Bytes)`; `PairingShown` and `PairingClaimed` are linear by their q1 field, wherever it sits, and every caller consumes them once; the field sits in the first constructor (`pairing-shown`, `pairing-claimed`) by choice, not by a refusal |
| `E385` §2 (`:67`), a constructor bound by `let` | none | `load: cannot infer type parameters` for a constructor bound by `let`; a constructor at a declared result type needs no annotation | **constrains:** every constructor below sits at a declared result type or a field of one; the one `let`-bound record is written under `the` |
| `lib/prelude/map.chiral:86`, `:99`, `:113-130` | a table over `E27`'s map refusing a held key (decision 8) | `m-insert-new` answers `(Maybe (Map K V))`, `none` at a held key; `m-insert` replaces; `m-lookup` answers `Maybe V`; all take `(-> K K Ord)` | agrees: `pairing-table-add` answers `none` and the caller keeps its table, `E381`'s `hop-table-read-twice` form (`docs/elements/specs/E381-router-hop-way-fields-hoptable-SPEC.md:229-233`); the rotating check replaces a record by `m-insert` (`pairing-table-put`) |
| design decision 6, the step floor; the table's quantity | "a step at or below the floor is refused" | `PairingTable`'s map field is unrestricted, so a holder of an older table value can check against a lower floor | **constrains, not refuses:** the function refuses as decided and the gate holds it; a copied older table is a limit named in §5, and making the table linear is a shape change for a `revisit` of the design, not this run |
| design decision 5, `pairing-offer-window` and `pairing-step` | values pinned from research before Step 0 | `records/findings.md` held no row for RFC 6238, RFC 4226, TOTP, HOTP or NIST SP 800-63B when this SPEC was drafted; the SPEC audit's `research` run wrote FD-246, which pins a 30 s step (RFC 6238, its item 5(f)) and a carried code valid at most 600 s (NIST SP 800-63B-4 §3.1.3.2 and §4.1.2.2) | **constrains:** Step 1 writes `pairing-step` 30 and `pairing-offer-window` 600 from FD-246; a profile may lower either under decision 5's override rule. No fixture row reads either value: every instant in a row is written in terms of the defs |
| the answer's wire form | "A answers with its key bytes" (Shape A form), no layout | decision 7's length rule binds any key read from an `n`-byte payload | **constrains:** the answer uses the claim's layout, its code field the code A matched, read by the same reader; `pairing-accept` reads its key alone, so the code field binds nothing, as the relay row of the position says |
| `E341`'s census (`docs/elements/specs/E341-security-index-every-shrednet-values-SPEC.md:27-40`) | every data under the directory `CryptoForm`-first (decision 12) | the census counts every data and one `insecure` atom per module | **constrains:** the five result sums and `PairingRead` also take `(l CryptoForm)` first; the module's one `insecure` atom is `pairing-crypto-form`'s body; fixtures and judge spell none |
| `E342`'s lists (`docs/elements/specs/E342-shrednet-name-check-every-name-SPEC.md:148-162`); `lib/evidence/user-refusal.chiral:61-62` | the names free (P1) | `git grep` finds no site of `Pairing`, `pairing-`, `prf-` or `gpr-` under `lib`, `prog` or `tools`; no component is reserved, no name is a reserved bare word (`table` stands only as a component), none carries a word of `ur-words` | agrees; Step 0 re-runs the grep |
| `E401`'s compare and import (`docs/elements/specs/E401-unsigned-grant-sixteen-bearer-bytes-SPEC.md:59`, `:170-176`) | the import line follows `tag-eq` wherever `K58` part A3 puts it | `E401` imports `crypto/poly1305`, 456 lines, no crossing | agrees. This module also leans on `pl-b1`, `pl-at`, `pl-empty`, `pl-zeros`, which A3 does not move; §5 names that for `K58` |
| `tools/test/run-tests.sh`, the phase | one phase line | `run_phase` lines reach 165; SPECs claim through 187 (`E403` 186, `E402` 187); `Phase 188` and `run_phase 188` occur nowhere under `docs/`, `tools/` or `.planning/DISPATCH-QUEUE.md` | **constrains:** Phase 188, re-grepped at Step 0 |
| `MAP.md`; the compiler closure (`E401` §2, `:73`, `:78`) | one `MAP.md` row (design §6 size) | `MAP.md` lists directories, and `shrednet/` is `E341`'s line; no compiler module imports a `protocol/` module | **constrains:** no `MAP.md` line; the promoted binary compiles the leaves and nothing is promoted |

- **Constraints carried into §3:** Step 0 waits on `E341`, `E342`, `E385` and
  the design's `revisit` against FD-246; the window and step from FD-246;
  A's own key tested as the claim's is before the answer is written;
  `prelude/fnv1a`; byte building through poly1305's helpers,
  no `bslice`; a two-byte little-endian length at offset 6; `(1 code Bytes)`
  and linear content in first constructors only; constructors at declared
  types; the answer in the claim's layout; result sums `CryptoForm`-first;
  `prf-` fixtures, `gpr-` judge; Phase 188; no `MAP.md` line.
- **Refusals:** none. Every target admits Shape A. The older-table limit is a
  limit of the decided shape, carried to §5 with the revisit it would take.

**Prior art.** The design's rows stand: FD-74 §3 pins one password test per
session and the attempt cap outside the PAKE (`records/findings.md:2891`), §4
the SAS figures and ZRTP's one guess (`:2883`). This stage re-ran the grep of
`records/findings.md` for `TOTP`, `HOTP`, `RFC 6238`, `RFC 4226`, `800-63`,
`out-of-band`, `numeric comparison` and `safety number`: no row on any of
them when drafted. The SPEC audit's `research` run wrote FD-246 for RFC 6238,
RFC 4226 and NIST SP 800-63B-4: six digits is the published floor, and every
source that admits it caps failed attempts across sessions and across fresh
codes (RFC 4226's lockout across sessions; NIST §3.2.2's 100 consecutive
failures, 10^-4 against six digits; NIST §3.1.3.2's rule that a new code does
not reset the count), where this face caps one compare per offer and per step
and nothing across them (FD-246 item 5, carried to §5). One row bears on the generator and was not cited by the design: FD-107
(`records/findings.md:3853`), an unkeyed check value stored beside a
low-entropy factor is an offline guessing oracle. Here one rotating code seen
on a wire or a screen lets a guesser grind the 10^6 sync codes offline against
the public party digests and recover the seed, so every later code is known.
That is the position's "seed captured" class reached by observation rather
than residency; it stays a limit said in the type, closed by `SN34`'s keyed
generator, and §5 hands the observation to `SN34`. **Research:** RFC 6238's
time step and delay and NIST SP 800-63B-4's lifetime for a carried code are
FD-246, which sets `pairing-step` and `pairing-offer-window`. Still owed:
Bluetooth's numeric comparison and Signal's safety numbers, only if `SN34`'s
design cites them.

## 3. Change plan (ordered, commit-sized)

Every compile, probe and phase run below goes through `tools/contain/contain.sh`
at the cap the VM admits, one heavy job at a time, and starts only when the
session lifts the hold on builds.

### Step 0: the base check

- **Target:** none written.
- **Change:** at the build's HEAD confirm `E342`, `E341` and `E385` have
  landed: `run_phase 139`, `138` and `174` in `tools/test/run-tests.sh`;
  `lib/protocol/shrednet/crypto-form.chiral` holding
  `(data CryptoForm () (insecure))`; `lib/protocol/shrednet/mark.chiral`
  holding `party-of`, `party-mark`, `mark-digest-get`, `mark-digest-bytes`,
  `mark-digest-word` and `mark-digest-cmp` at §2's types;
  `lib/prelude/fnv1a.chiral` holding `fnv1a`. Confirm the `revisit` of
  `docs/arcs/parts/shrednet-SN24.md` decisions 1 and 6 against
  `records/findings.md` FD-246 (item 5: no cap across offers or steps, no
  delay step) has returned; on any verdict but HOLDS this SPEC is revisited
  before Step 1. Confirm FD-246 still reads 30 s (RFC6238:318) and 600 s
  (SP80063B4:1099, :1819). Re-run §2's
  name grep; confirm the module, `tools/test/samples/e404/`,
  `tools/test/census/pairing-offer-code.chiral`, `prog/gate-pairing.chiral`
  and `tools/test/pairing.sh` absent; re-grep `Phase 188` and
  `run_phase 188`. Re-read `lib/crypto/poly1305.chiral:27-43` and `:232-239`
  as §2 cites them. Any miss stops the run and returns to the session.
- **Size:** none.

### Step 1: the pairing module

- **Target:** `lib/protocol/shrednet/pairing.chiral`, new.
- **Change:** this text. No
  `module` coordinate, as `E341`'s and `E385`'s modules carry none. A leaf.
  Each mutant needle of §4 sits on its own line here.

  ```
  ; pairing.chiral -- the pairing as a plain code exchange (E404,
  ; docs/elements/specs/E404-pairing-plain-code-exchange-one-SPEC.md; design
  ; docs/arcs/parts/shrednet-SN24.md). A holds an offer over a sync code a
  ; person carries to B; B claims with the code and its key bytes; A's check
  ; spends the offer on every arm, so one guess per code. Both records seed a
  ; rotating code from the sync code and the two party digests in
  ; mark-digest-cmp order; the rotating check admits one compare per step and
  ; raises the floor on each. The code crosses as plain bytes and binds nothing
  ; about the exchange. No printed form. The PAKE and keyed generator are
  ; shrednet/SN34's, revocation shrednet/SN26's. tag-eq's home is
  ; crypto-primitives/K58's to settle; the import line follows it.

  (import "prelude/prelude")
  (import "prelude/maybe")
  (import "prelude/map")
  (import "prelude/fnv1a")
  (import "protocol/shrednet/crypto-form")
  (import "protocol/shrednet/mark")
  (import "crypto/poly1305")

  (def pairing-crypto-form CryptoForm insecure)
  (def pairing-code-width I64 6)
  (def pairing-claim-head I64 8)        ; the code's 6 B, then the key length's 2 B
  (def pairing-offer-window I64 600)    ; seconds: NIST SP 800-63B-4's 10-minute ceiling, FD-246
  (def pairing-step I64 30)             ; seconds: RFC 6238's default step, FD-246

  (data PairingOffer ((l CryptoForm)) (pairing-offer-of (1 code Bytes) (expiry I64)))
  (data PairingClaim ((l CryptoForm)) (pairing-claim-of (1 code Bytes) (key Bytes)))
  (data Pairing ((l CryptoForm))
    (pairing-of (peer (Party party-crypto-form)) (seed Bytes) (floor I64)))
  (data PairingTable ((l CryptoForm))
    (pairing-table-of (rows (Map (MarkDigest party-crypto-form) (Pairing l)))))

  (data PairingShown ((l CryptoForm)) (pairing-shown (code Bytes) (1 o (PairingOffer l))))
  (data PairingClaimed ((l CryptoForm))
    (pairing-claimed (payload Bytes) (1 c (PairingClaim l))) (pairing-claim-refused))
  (data PairingRead ((l CryptoForm)) (pairing-read (code Bytes) (key Bytes)) (pairing-unread))
  (data PairingChecked ((l CryptoForm))
    (pairing-paired (p (Pairing l)) (answer Bytes))
    (pairing-mismatch) (pairing-expired) (pairing-short) (pairing-key-refused))
  (data PairingAccepted ((l CryptoForm)) (pairing-accepted (p (Pairing l))) (pairing-answer-short))
  (data PairingStepped ((l CryptoForm))
    (pairing-step-ok (t (PairingTable l))) (pairing-step-wrong (t (PairingTable l)))
    (pairing-step-stale) (pairing-step-unpaired))

  ; the compare: false unless both operands are six bytes, then tag-eq
  (def pairing-code-same (-> Bytes Bytes Bool)
    (lam (a b)
      (case (and (=i (blen a) pairing-code-width) (=i (blen b) pairing-code-width))
        (true (tag-eq a b))
        (false false))))

  ; the generator: FNV-1a-64 of seed and step, sign bit cleared, mod 10^6, six digits
  (def pairing-code-pad (-> Str Bytes)
    (lam (s)
      (case (<i (str-len s) pairing-code-width)
        (true (pairing-code-pad (str-cat "0" s)))
        (false (str->bytes s)))))
  (def pairing-code-at (-> Bytes I64 Bytes)
    (lam (seed t)
      (pairing-code-pad (i64->str (%
        (band (fnv1a (bcat seed (mark-digest-word t))) 9223372036854775807)
        1000000)))))

  (def pairing-digest (-> (Party party-crypto-form) (MarkDigest party-crypto-form))
    (lam (p) (mark-digest-get party-crypto-form (party-mark party-crypto-form p))))
  (def pairing-seed (-> Bytes (Party party-crypto-form) (Party party-crypto-form) Bytes)
    (lam (code a b)
      (let (da (pairing-digest a))
        (let (db (pairing-digest b))
          (case (mark-digest-cmp party-crypto-form da db)
            (gt (bcat (bcat code (mark-digest-bytes party-crypto-form db)) (mark-digest-bytes party-crypto-form da)))
            (lt (bcat (bcat code (mark-digest-bytes party-crypto-form da)) (mark-digest-bytes party-crypto-form db)))
            (eq (bcat (bcat code (mark-digest-bytes party-crypto-form da)) (mark-digest-bytes party-crypto-form db))))))))

  ; the payload: code, key length (2 B LE), key, zeros to n; read without bslice
  (def pairing-key-fits (-> Bytes I64 Bool)
    (lam (key n)
      (and (<i 0 (blen key))
           (and (<i (blen key) 65536) (<=i (+ pairing-claim-head (blen key)) n)))))
  (def pairing-copy (-> Bytes I64 I64 Bytes Bytes)
    (lam (b i end acc)
      (case (<i i end)
        (true (pairing-copy b (+ i 1) end (bcat acc (pl-b1 (pl-at b i)))))
        (false acc))))
  (def pairing-zero-from (-> Bytes I64 I64 Bool)
    (lam (b i end)
      (case (<i i end)
        (true (case (=i (pl-at b i) 0) (true (pairing-zero-from b (+ i 1) end)) (false false)))
        (false true))))
  (def pairing-payload (-> Bytes Bytes I64 Bytes)
    (lam (code key n)
      (bcat (bcat (bcat code (pack-u16 (blen key))) key)
            (pl-zeros (- n (+ pairing-claim-head (blen key)))))))
  (def pairing-payload-read (-> Bytes I64 (PairingRead pairing-crypto-form))
    (lam (p n)
      (case (and (=i (blen p) n) (<=i pairing-claim-head n))
        (false pairing-unread)
        (true
          (let (k (unpack-u16 p pairing-code-width))
            (case (<i 0 k)
              (false pairing-unread)
              (true
                (case (<=i (+ pairing-claim-head k) n)
                  (false pairing-unread)
                  (true
                    (case (pairing-zero-from p (+ pairing-claim-head k) n)
                      (false pairing-unread)
                      (true (pairing-read
                              (pairing-copy p 0 pairing-code-width pl-empty)
                              (pairing-copy p pairing-claim-head (+ pairing-claim-head k) pl-empty)))))))))))))

  (def pairing-offer (-> Bytes I64 (PairingOffer pairing-crypto-form))
    (lam (code now) (pairing-offer-of code (+ now pairing-offer-window))))
  (def pairing-offer-code (-> (1 o (PairingOffer pairing-crypto-form)) (PairingShown pairing-crypto-form))
    (lam (o) (case o ((pairing-offer-of c e) (pairing-shown c (pairing-offer-of c e))))))
  (def pairing-claim (-> Bytes Bytes I64 (PairingClaimed pairing-crypto-form))
    (lam (code key n)
      (case (and (=i (blen code) pairing-code-width) (pairing-key-fits key n))
        (true (pairing-claimed (pairing-payload code key n) (pairing-claim-of code key)))
        (false pairing-claim-refused))))

  (def pairing-check (-> (1 o (PairingOffer pairing-crypto-form)) Bytes Bytes I64 I64
                         (PairingChecked pairing-crypto-form))
    (lam (o key p n now)
      (case o ((pairing-offer-of code expiry)
        (case (pairing-key-fits key n)
          (false pairing-key-refused)
          (true
            (case (<i now expiry)
              (false pairing-expired)
              (true
                (case (pairing-payload-read p n)
                  (pairing-unread pairing-short)
                  ((pairing-read c k)
                    (case (pairing-code-same code c)
                      (false pairing-mismatch)
                      (true (pairing-paired
                              (pairing-of (party-of k) (pairing-seed c (party-of k) (party-of key)) -1)
                              (pairing-payload c key n))))))))))))))

  (def pairing-accept (-> (1 c (PairingClaim pairing-crypto-form)) Bytes I64
                          (PairingAccepted pairing-crypto-form))
    (lam (c a n)
      (case c ((pairing-claim-of code key)
        (case (pairing-payload-read a n)
          (pairing-unread pairing-answer-short)
          ((pairing-read ac ak)
            (pairing-accepted
              (pairing-of (party-of ak) (pairing-seed code (party-of ak) (party-of key)) -1))))))))

  (def pairing-peer (-> (Pairing pairing-crypto-form) (Party party-crypto-form))
    (lam (r) (case r ((pairing-of p s f) p))))
  (def pairing-table-empty (PairingTable pairing-crypto-form)
    (pairing-table-of (m-empty (MarkDigest party-crypto-form) (Pairing pairing-crypto-form))))
  (def pairing-table-get (-> (PairingTable pairing-crypto-form) (MarkDigest party-crypto-form)
                             (Maybe (Pairing pairing-crypto-form)))
    (lam (t d) (case t ((pairing-table-of m)
      (m-lookup (MarkDigest party-crypto-form) (Pairing pairing-crypto-form)
                (mark-digest-cmp party-crypto-form) d m)))))
  (def pairing-table-add (-> (PairingTable pairing-crypto-form) (Pairing pairing-crypto-form)
                             (Maybe (PairingTable pairing-crypto-form)))
    (lam (t r) (case t ((pairing-table-of m)
      (maybe-map (Map (MarkDigest party-crypto-form) (Pairing pairing-crypto-form))
                 (PairingTable pairing-crypto-form)
                 (lam (m2) (pairing-table-of m2))
                 (m-insert-new (MarkDigest party-crypto-form) (Pairing pairing-crypto-form)
                               (mark-digest-cmp party-crypto-form) (pairing-digest (pairing-peer r)) r m))))))
  (def pairing-table-put (-> (PairingTable pairing-crypto-form) (MarkDigest party-crypto-form)
                             (Pairing pairing-crypto-form) (PairingTable pairing-crypto-form))
    (lam (t d r) (case t ((pairing-table-of m)
      (pairing-table-of (m-insert (MarkDigest party-crypto-form) (Pairing pairing-crypto-form)
                                  (mark-digest-cmp party-crypto-form) d r m))))))

  ; one compare per step above the floor; the floor rises on every compare
  (def pairing-rotating-check (-> (PairingTable pairing-crypto-form) (MarkDigest party-crypto-form) I64 Bytes
                                  (PairingStepped pairing-crypto-form))
    (lam (t d now code)
      (case (pairing-table-get t d)
        (none pairing-step-unpaired)
        ((some r) (case r ((pairing-of p s f)
          (let (st (/ now pairing-step))
            (case (or (<i now 0) (<=i st f))
              (true pairing-step-stale)
              (false
                (let (t2 (pairing-table-put t d (the (Pairing pairing-crypto-form) (pairing-of p s st))))
                  (case (pairing-code-same (pairing-code-at s st) code)
                    (true (pairing-step-ok t2))
                    (false (pairing-step-wrong t2)))))))))))))
  ```

  Before the commit: the module compiles inside A1's fixture (Step 3), and
  Phases 138 and 139 run green over it, their printed counts moved by ten
  data, one constant and the module's names.
- **Size:** M, about 200 lines (the design's estimate of 130 did not count
  the result sums, the copy fold or the table helpers).

### Step 2: the owed probes, measured

- **Target:** none in the tree; sources and readings in the build run's own
  scratch subfolder, appended to this SPEC as a dated section "Build readings"
  by the build run.
- **Change:** the design's P1 to P4 (`docs/arcs/parts/shrednet-SN24.md:220-232`)
  and two this SPEC adds, each a measure-first step:
  - **P1** a scratch module importing `prelude/prelude`,
    `protocol/shrednet/crypto-form`, `protocol/shrednet/mark`,
    `crypto/poly1305` and `protocol/shrednet/pairing` compiles natively: exit
    0 and a non-empty ELF. Must show also: Phase 139 green over the tree
    holding the module.
  - **P2** is rows L1r and L1a. Must show: a fixture checking one offer twice
    is refused at load, its last non-empty stderr line recorded verbatim and
    pinned as L1r's golden; the same fixture checking it once runs to 42.
  - **P3** is rows W7 and W00 with mutant K2. Must show: base `w7 false`,
    `w00 false`; under K2 `w7 true`, `w00 true`.
  - **P4** is rows G0, G1, G4, G8 and G40, and mutant K8. Predicted from
    reference arithmetic (Python, FNV-1a-64 over the bytes Step 3 names; the
    script in the build's scratch): `g0 206616`, `g1 796025`, `g4 788444`
    (FNV-1a-64 at step 4 is -8061047304709987364 as an `I64`), `g8 042960`
    (the zero pad), `g40 260291` (step 2^40). Under K8, `g4 -987364` if `%`
    truncates toward zero, as x86 `idiv` does. The build pins the measured
    lines.
  - **P5** (added) the literal `9223372036854775807` loads as an `I64` and
    `(band -1 9223372036854775807)` prints `9223372036854775807`.
  - **P6** (added) each constructor placement of Step 1 loads without `the`
    except the one written under it; any other placement the loader refuses
    is written under `the` and recorded.
- **Size:** none in the tree.

### Step 3: the fixtures

- **Target:** `tools/test/samples/e404/`, new: `rows.chiral`, `l1r.chiral`,
  `l1a.chiral`, `r1r.chiral`, `r1a.chiral`, `a1.chiral`, `n1-site.chiral`.
  Names prefixed `prf-`.
- **Change:** `rows.chiral` defines `prf-rows`, printing one line per row
  then `end`. Its constants: A's key `"alice-key"`, B's key `"bob-key"`, the
  sync code `"042917"`, `n` 256, A's offer at instant 100. Predicted digests
  (reference arithmetic): FNV-1a-64 of `bob-key` begins byte `0x02`, of
  `alice-key` byte `0x05`, so `bob-key`'s digest is the lesser and the seed is
  `"042917"`, then its 24 B, then `alice-key`'s 24 B, 54 B in all. Rows:
  - **CP** B's claim payload: `cp 256 7 0 98 121 0` (its length, bytes 6, 7,
    8, 14 and 15).
  - **P1** the pairing both ways: `p1 paired a-peer 2 b-peer 5 seed 54 same`
    (A's record names B's digest, byte 0; B's names A's; both seeds 54 B and
    equal by a fixture's byte compare).
  - **M1** a claim of `"042918"`: `m1 mismatch`.
  - **X0** checked at `(+ 100 (- pairing-offer-window 1))`: `x0 paired`.
    **X1** at `(+ 100 pairing-offer-window)`: `x1 expired`.
  - **WK** an offer over `"042917"` and one zero byte, a valid claim of
    `"042917"`: `wk mismatch`.
  - **W0**, **W5**, **W7**, **W17**, **W00** `pairing-code-same` of
    `"042917"` against the empty bytes, `"04291"`, `"042917"` and a zero byte,
    `"042917"` and eleven zero bytes, and the empty bytes against the empty
    bytes: each `false`.
  - **C0** a claim with an empty key: `c0 refused`. **CN** a key of 249 B at
    `n` 256: `cn refused`. **KA** A's check of B's valid claim with A's own
    key of 249 B at `n` 256: `ka refused`.
  - **L0** a hand-built payload whose length field reads 0: `l0 short`.
    **LN** one whose field reads 249 at `n` 256: `ln short`. **LT** a valid
    payload with byte 200 set to 1: `lt short`. **LW** a valid payload of 255
    B at `n` 256: `lw short`.
  - **AS** `pairing-accept` over a 255 B answer: `as short`.
  - **T1** A's table after adding B's record: `t1 added`. **T2** B's record
    added again: `t2 held`.
  - **R0** on A's table, B's `pairing-code-at` at step 0 checked at instant 0:
    `r0 ok`; the same again on the table it answered: `r0 stale`.
  - **RA** step 1 at `(* 1 pairing-step)` after R0: `ra ok`.
  - **RW** a fresh table, a wrong code at step 0: `rw wrong`; then the right
    code at step 0 on the table it answered: `rw stale`.
  - **RX** a fresh table, a wrong code at step 3: `rx wrong`.
  - **RN** instant -1: `rn stale`. **RU** an unpaired digest: `ru unpaired`.
  - **G0**, **G1**, **G4**, **G8**, **G40** the code on A's seed at steps 0,
    1, 4, 8 and 2^40, as Step 2 P4 predicts.
  - **S1** `pairing-offer-code` of A's offer: `s1 042917`, its offer then
    checked to `paired`.

  `l1r.chiral` checks one offer, then checks it again; `l1a.chiral` checks it
  once and answers 42. `r1r.chiral` names `secure`; `r1a.chiral` the same over
  `pairing-crypto-form`, answering 42. `a1.chiral` imports the module and
  calls `pairing-check` under an empty port set. `n1-site.chiral` holds one
  `pairing-offer-code` atom. Fixtures may compare bytes by `str-eq` over
  `bytes->str`; the module and the judge do not.
- **Size:** M, about 160 lines.

### Step 4: the residue module

- **Target:** `tools/test/census/pairing-offer-code.chiral`, new.
- **Change:** `pairing-offer-code-entries`, empty, on `E341`'s residue form
  (`GjEntry`, `lib/evidence/gate-judge.chiral:296-349`), as `E401` Step 4.
  `shrednet/SN22`-style callers in the subject, when they land, list here.
- **Size:** S, about 15 lines.

### Step 5: the judge

- **Target:** `prog/gate-pairing.chiral`, new.
- **Change:** `E401` Step 5's form (`docs/elements/specs/E401-unsigned-grant-sixteen-bearer-bytes-SPEC.md:290-353`),
  entry `gate-pairing-main`, names `gpr-`, no `protocol/` or `crypto/` import,
  no atom `insecure` or `pairing-offer-code` (needles are `Str` literals).
  Rows over one set, goldens held as literals: every line of Step 3's rows
  child, the child exiting 0 with stderr empty and last line `end`; **L1**
  `l1r.blob` refused with P2's pinned line, `l1a.blob` to 42; **R1**
  `r1r.blob` refused with `load: unknown name secure`, `r1a.blob` to 42;
  **A1** `a1.blob` compiles, not run; **C1** the set's `pairing.chiral` read
  by `read-all-forms`: the body of `pairing-code-same` holds exactly one
  `tag-eq` atom, the bodies of `pairing-check` and `pairing-rotating-check`
  each hold one `pairing-code-same` atom and no `tag-eq`, and none of those
  three bodies holds an atom among `bget`, `bslice`, `pl-at`, `te-fold`,
  `str-eq`, `bytes->str`, `str-cmp`; printed
  `c1 tag-eq 1 via 2 forbidden 0`; the module as a whole holds no `bslice`
  or `str-sub` atom, printed `c1 slice 0`; **N1** `E401`'s N1 over the walk
  list with exempt file `lib/protocol/shrednet/pairing.chiral` and its
  definition site, residue `pairing-offer-code-entries`, the reading
  `CR-pairing-offer-code-<n>`. Under `mode full` each mutant set is checked
  different from the base, then judged, its red set compared with §4's table.
- **Size:** L, about 260 lines.

### Step 6: the front end

- **Target:** `tools/test/pairing.sh`, new.
- **Change:** `E401` Step 6's form (`:355-379`): `CC`, `judge.sh`, one
  `JUDGE="$REPO/prog/gate-pairing.chiral"` line, `set_of`, the `mutant`
  helper, which here takes one or more needle and replacement pairs, each
  refused unless its needle matches one line; the walk list with the module
  added before Step 1's commit; K13's list adding `n1-site.chiral`.
- **Size:** M, about 100 lines.

### Step 7: the phase line and the first reading

- **Target:** `tools/test/run-tests.sh`; `records/census-readings.md`.
- **Change:** `run_phase 188 "the pairing: one compare per offer, a width guard before tag-eq, one compare per rotating step (E404)" pairing.sh`
  after the last `run_phase` line, cut against the index's copy and staged by
  `git apply --cached`, as `E401` Step 7. Then `tools/test/pairing.sh --record`
  once on the green tree appends `CR-pairing-offer-code-1` at the end of
  `records/census-readings.md` (append only).
- **Size:** S, one line and one row.

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same
> blob until two consecutive agree, a non-empty check before every `cmp`, a stop
> at `C4`. A comment-only edit counts. Steps 1 and 5 touch leaves outside the
> compiler closure (§2), so the promoted binary compiles them and nothing is
> promoted (`docs/definitions/working-discipline.md:23`, `:72`); the build
> confirms it by finding no `pairing-check` label in the resolved
> `prog/compiler.prog` blob. The stage changes `lib/`, `prog/` and `tools/`
> and runs the suite, so it runs as the one gate stage live
> (`docs/decisions/decision-dispatch-cadence.md:56-60`).

## 4. Conformance gate

- **Baseline:** no pairing type exists and no phase reads one; `tag-eq` has
  one caller, `aead-open` (`lib/crypto/poly1305.chiral:253`), and `E401`'s
  `grant-same` once it lands; Phase 188 is absent.
- **Expected:** Phase 188 prints every row ok on the base set and each
  mutant's red set as pinned below. The red sets are **predicted** from the row
  arithmetic; the build measures each and pins the measured set here before
  the phase line lands, recording any difference with its cause.

  | mutant | edit (needle → replacement) | breaks | predicted red set |
  |---|---|---|---|
  | K1 | `(data PairingOffer ((l CryptoForm)) (pairing-offer-of (1 code Bytes) (expiry I64)))` → the same with `(code Bytes)` | the offer kept: a second compare against one offer can be written | L1 (`l1r.blob` compiles and runs) |
  | K2 | `(case (and (=i (blen a) pairing-code-width) (=i (blen b) pairing-code-width))` → `(case true` | the width guard | W7, W17, W00, WK |
  | K3 | `(true (tag-eq a b))` → `(true (str-eq (bytes->str a) (bytes->str b)))` | an early-exit compare, same truth table | C1 |
  | K4 | `(case (<i now expiry)` → `(case true` | the expiry test | X1 |
  | K5 | `(case (or (<i now 0) (<=i st f))` → `(case (<i now 0)` | the step floor | R0, RW |
  | K6 | `(false (pairing-step-wrong t2)))))))))))))` → `(false (pairing-step-wrong t)))))))))))))` | the floor left on a rotating mismatch | RW |
  | K7 | `(case (<=i (+ pairing-claim-head k) n)` → `(case true` | the key length tested against `n` | LN (the key read past `n` as zeros through `pl-at`, so the check answers `paired`) |
  | K8 | `(band (fnv1a (bcat seed (mark-digest-word t))) 9223372036854775807)` → `(fnv1a (bcat seed (mark-digest-word t)))` | the sign clear | G4 |
  | K9 | `(case (<i 0 k)` → `(case true` | the zero length refused | L0 |
  | K10 | `(case (pairing-zero-from p (+ pairing-claim-head k) n)` → `(case true` | the zero tail | LT |
  | K11 | `(m-insert-new (MarkDigest party-crypto-form) (Pairing pairing-crypto-form)` → `(m-insert-some (MarkDigest party-crypto-form) (Pairing pairing-crypto-form)`, with `m-insert-some` (`some` of `m-insert`) added after the import lines | a second pairing replacing the first | T2 |
  | K12 | `crypto-form.chiral` (scratch copy): `(data CryptoForm () (insecure))` → `(data CryptoForm () (insecure) (secure))` | the kind admits `secure` | R1 |
  | K13 | the walk list gains `tools/test/samples/e404/n1-site.chiral` | a `pairing-offer-code` site outside the module, unlisted | N1 |
  | K14 | `(import "crypto/poly1305")` → `(import "crypto/poly1305") (import "protocol/render")` | the composite's empty crossings | A1 |
  | K15 | `(case (pairing-code-same (pairing-code-at s st) code)` → `(case true` | the rotating compare dropped | RW, RX |

- **Named phase:** Phase 188, `tools/test/pairing.sh`, judged by
  `prog/gate-pairing.chiral`.
- **Mutant:** K1 to K15 above, each run by the phase; K13 over the walk, the
  rest over a scratch `lib/`. K2 also reads `tag-eq`'s zero read on every run:
  if `tag-eq` gains its own guard in `crypto-primitives/K58`, K2 stops
  reddening W7 and W00 and the phase says so.
- **Done when:** the suite is green with Phase 188 reading every row ok and
  every red set matching the table as pinned by the build run,
  `CR-pairing-offer-code-1` recorded, Phases 31, 44 and 116 unchanged from the
  baseline, Phases 138, 139 and 174 green with this module under their subject
  root, and Step 2's readings appended to this SPEC.

## 5. Residue and links

- **Deliberately unbuilt:**
  - The PAKE, the keyed generator and which construction runs:
    `shrednet/SN34`, under `records/author-calls.md:666` (`unreviewed`).
    Only option (a) keeps this face (design decision 10).
  - The seed recoverable from one observed rotating code by grinding 10^6
    sync codes offline against the public digests (FD-107,
    `records/findings.md:3853`): a limit said in the type, for `shrednet/SN34`'s
    keyed generator to close; `SN34`'s design should cite FD-107.
  - A copied older `PairingTable` checks against a lower floor: the floor
    holds for whoever keeps the latest table. Making the table linear, as
    `E381`'s hop table is held, is a `revisit` of the design
    (`docs/arcs/parts/shrednet-SN24.md`, decision 6) with this run as its
    trigger; not blocking.
  - The answer's code field binds nothing; the relay that swaps key bytes is
    the position's limit, closed by `shrednet/SN34`.
  - Against FD-246 (RFC 4226, RFC 6238, NIST SP 800-63B-4), item 5, each a
    trigger for the `revisit` of `docs/arcs/parts/shrednet-SN24.md`
    decisions 1 and 6 that Step 0 waits on: (b) no count of failures across
    offers, where NIST §3.1.3.2 forbids a fresh code resetting the count;
    (c) no cap across rotating steps, so at a 30 s step a stranger holding a
    paired digest gets 2880 guesses a day, about 65% over a year, against
    NIST §3.2.2's 100 consecutive failures and RFC 4226's lockout across
    sessions; (d) the current step alone, where RFC 6238 recommends one step
    of delay. Each changes the record or the check's arms, so this SPEC adds
    none of them.
  - Six digits as a binding of two parties sit below NIST's 40-bit binding
    code (FD-246 item 5(e)); `shrednet/SN34`'s design should cite it beside
    FD-107.
  - Revocation and re-pairing: `shrednet/SN26`. The sync code's source:
    `E215` (`crypto-primitives/K18`). A trusted instant: `clock/TI1`.
  - Constant time below source: `crypto-primitives/K54`. Where `tag-eq` lives:
    `crypto-primitives/K58` part A3; this module also uses poly1305's
    `pl-b1`, `pl-at`, `pl-empty` and `pl-zeros`, which A3's move should keep
    importable or this module's import follows them.
  - The seal over the frame carrying the claim: `shrednet/SN30`. Binding the
    pairing to a key: `shrednet/SN33`.
  - The register's three unnamed classes (the human channel observed, a relay,
    a stranger's lockout), named by the design for `docs/definitions/bug-classes.md`.
- **Follow-on:** `E381` takes the returned `Party` into `hop-table-read` in the
  subject; `E357` carries the payloads. The design's `revisit` against FD-246
  before Step 0.
- **Related:** [[arcs/parts/shrednet-SN24]], [[arcs/shrednet-arc]],
  [[elements/specs/E401-unsigned-grant-sixteen-bearer-bytes-SPEC]],
  [[elements/specs/E385-insecure-mark-values-address-typed-SPEC]],
  [[elements/specs/E381-router-hop-way-fields-hoptable-SPEC]],
  [[elements/specs/E341-security-index-every-shrednet-values-SPEC]],
  [[banks/attack-position]], [[banks/wire]].

## 6. SPEC audit, 2026-11-22

**PASS** after eight FIXes, text-level. No author-tier FLAG. Read at
`dd731632` against the pack bundle for `E404` at SPEC level, with narrow
greps. No compiler and no `tools/contain/contain.sh` ran, so every red set,
count and probe reading stays **predicted** and owed to the build run.

- **Citation truth.** `E385` `:195-233`, `:40`, `:60`, `:67`, `:79`, `:610`;
  `apc.chiral:124-130`; `poly1305.chiral:27-43`, `:232-239`; `elf.chiral:15`,
  `:45-46`; `prelude.chiral:103-104`; `map.chiral:86`, `:99`, `:113`;
  `maybe.chiral:11`; `status-ledger.md:210`; `gate-linear-record.chiral:126`;
  `gate-judge.chiral:296-349`; `E401` `:59`, `:73`, `:78`, `:170-176`,
  `:290-353`, `:355-379`; `E341` `:27-40`; `E342` `:148-162`;
  `user-refusal.chiral:61-62`; `working-discipline.md:23`, `:72`;
  `decision-dispatch-cadence.md:56-60`; FD-74 `:2883`, `:2891`; FD-107
  `:3853` read as used. FIX: the design's anchors were off (§5 `:141-144`,
  decisions `:148-159`, P1 to P4 `:220-232`). FIX: `E391`'s census row is
  `:75`, not `:76`. FIX: `hop-table-read-twice` is at `E381` `:233`, so the
  span is `:229-233`. FIX: P17 of Phase 45 (`gate-linear-record.chiral:136-137`)
  shows a q1 field in any constructor makes the type linear, not that one in a
  second constructor is refused; the §2 row now says the first-constructor
  placement is a choice.
- **Code-forces honesty.** Shape A holds; no settled shape was re-decided. The
  reference arithmetic was re-run (Python, FNV-1a-64 over Step 3's bytes):
  digests' first bytes `0x02` and `0x05`, the 54 B seed, `g0 206616`,
  `g1 796025`, `g4 788444` (hash -8061047304709987364), `g8 042960`,
  `g40 260291`, K8's `-987364`, and CP's `256 7 0 98 121 0` all agree. Ord's
  arms reach the module through `prelude/map`, as imports are transitive
  (`closconv-driver.chiral` calls `m-lookup` without importing the map).
- **Plan sizing.** Each step is one commit; Steps 1 and 5 carry the build rule
  and why nothing is promoted. FIX: the module holds ten data, not eleven.
- **Gate soundness.** Fifteen mutants, each with a needle that occurs once in
  Step 1's text (checked by script; the text balances to 43 top-level forms),
  each red set checked against the rows. FIX: `pairing-check` wrote A's own
  key into the answer untested, so a key past `n` or over 65535 B gave B an
  answer it refuses while A had recorded the pairing; decision 7's rule now
  binds A's key through `pairing-key-fits`, shared with `pairing-claim`, the
  arm `pairing-key-refused` answers it, and row KA holds it.
- **Residue.** Every `E#` named is minted.
- **Prior art.** FIX: the owed research is FD-246 (RFC 6238 and RFC 4226
  pinned raw this run, NIST SP 800-63B-4 reused and re-fetched identical).
  `pairing-step` 30 and `pairing-offer-window` 600 come from it, and Step 0
  waits on a `revisit` of design decisions 1 and 6 against its item 5: no cap
  across offers or steps, and no delay step, where both sources cap failures
  across sessions and fresh codes.
- **`records/author-calls.md:666`.** The row is `unreviewed` at `dd731632`,
  with no ruling on it in the register or the queue. FIX: §1 read as though
  option (a) were chosen; it now says the face is the one (a) would keep.
  Should the author rule (b) or (c), this face gains a compared string, and
  `SN34`'s design names that exception to requirement 5 (design decision 10).

**Owed at the build:** Step 2's P1 to P6; every row's base reading, KA's
included; K1 to K15's red sets, pinned in §4 before the phase line lands;
Phases 138 and 139's moved counts; `CR-pairing-offer-code-1`.
