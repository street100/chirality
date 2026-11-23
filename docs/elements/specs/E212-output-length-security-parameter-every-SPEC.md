---
element: E212
slug: output-length-security-parameter-every
title: "**The output length as a security parameter: every keyed output's length is read from its use label, 64 or 128 bits for a tag by the site …"
design: arcs/parts/crypto-primitives-K27.md
status: draft
updated: 2026-11-23
---

# E212 SPEC: **The output length as a security parameter: every keyed output's length is read from its use label, 64 or 128 bits for a tag by the site …

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/crypto-primitives-K27.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

The author's standing order holds nothing in the crypto lane to implementation
until the memopts track finishes. This plan is for that later wave. Probes in
§2 ran 2026-11-22 at `68b95881` with the released `bin/chirality-bin`, in a
scratch folder, and were not kept.

## 1. Deliverable

- **After this runs:** one gate phase proves the site table in code. Every arm
  of the three use-label sums reads the length the table states. `TagLen` has
  exactly two arms, both at 64 bits or more, so no authenticator spells a
  shorter length. A witness checked under `x-tag t64` fails to load at a site
  that names `x-tag t128`, while its twin at `t128` loads, lowers and runs. A
  64-bit tag over one key and one message is no prefix of the 128-bit tag over
  the same inputs. Both hold again for `x-seal`, which reads `TagLen`.
- **Chosen shape:** Shape B, the label is the index and the length is read from
  it (`docs/arcs/parts/crypto-primitives-K27.md:196-209`, called at `:234-241`).
  The carrier is `E214`'s domain index (`docs/arcs/parts/crypto-primitives-K36.md`
  Q2), the label values are `E207`'s, and the tags are `E244`'s. This element adds
  no index and no `lib/` module (`docs/arcs/parts/crypto-primitives-K27.md:262-265`,
  `:284-286`).
- **Non-goals:**
  - the per-site choice of label at each consumer (`K45`, `K46`, `K47`): each
    consumer's own gate states which label its site takes. This gate checks
    label against length.
  - a meet of two tag lengths. Shape B has none (`:241`).
  - a record field at a concrete data-term index (`docs/arcs/parts/crypto-primitives-K27.md:98`,
    probe 6). It is still refused at load (§2), and no check here needs one.
  - a forged witness from a constructor call (P5, GAP-28). The refusal holds for
    values made through the module, and §5 carries the limit.
  - `K47`'s window identifier under its own label at `L = m`. No label for it
    exists in `E207`, and `K47` is unminted.

## 2. What the code forces

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `E207`'s module, `lib/crypto/domain.chiral` | the arms and their `L`, read through `digest-bits`, `derive-bits`, `duplex-bits` (`docs/elements/specs/E207-domain-separator-SPEC.md:102`) | absent. `E207` is `audited`, unbuilt (`docs/elements/specs/E207-domain-separator-SPEC.md:6`); `lib/crypto/` holds `chacha`, `keccak-p`, `poly1305`, `prim`, `shamir`, `shamir-refresh`. Its step 1 waits on nothing (`:119`) | constrains: every step here waits on `E207` built |
| `x-seal`'s length | `x-seal t64` for `K47`'s frame and `x-seal t128` for a compartment, a disk block, the record and a parcel (`docs/arcs/parts/crypto-primitives-K27.md:142`, `:145`, `:147`), the floor `TagLen`'s closed set for `x-tag` and `x-seal` (`:156-158`), Q2 RESOLVED by `K19` Q9 (`:246`), as amended 2026-11-22 (CP-81) | `K19` Q9 puts `x-seal` on `TagLen` as Motorist's τ (`docs/arcs/parts/crypto-primitives-K19.md:253`), and `E244` waits on the `E207` revisit that makes it so (`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:192-193`). `E207`'s SPEC still writes `x-seal` field-free (`docs/elements/specs/E207-domain-separator-SPEC.md:97-98`) and names no `d-commit` (⚑ *2026-11-23: it writes `x-seal (tlen TagLen)` and `d-commit` since CP-83, `docs/elements/specs/E207-domain-separator-SPEC.md:97-98`, so that revisit has landed and the wait reads `E207` built, §7*) | constrains: the gate reads `x-seal t64` at 64 and `x-seal t128` at 128. Step 1 waits on `E207` built with that revisit, which `K19` owes (`docs/arcs/parts/crypto-primitives-K19.md:366-367`) and this run does not write. The witness under `x-seal` is `E244`'s `seal`, built at its step 4, so the seal rows wait on that step (step 4 here) |
| the keyed name | `x-name` at 128 (`:149`), Q3 RESOLVED (`:247`), as amended 2026-11-22 (CP-81) | `E207`'s SPEC holds `x-name`, tag 132, at 128 (`docs/elements/specs/E207-domain-separator-SPEC.md:278`), from `E217` | agrees |
| arms the design's first table predated | the table at `:139-154`, whose derived-key row now carries `d-epoch` and `d-commit` (`:152`, CP-81) | `E207`'s SPEC adds `d-epoch` at 256 (`docs/elements/specs/E207-domain-separator-SPEC.md:279`); `K19` adds `d-commit` at 256 (`docs/arcs/parts/crypto-primitives-K19.md:204-206`), one of the two arm changes in `E207`'s owed revisit. `E207` holds `d-stage s` at 256 unwritten (`docs/elements/specs/E207-domain-separator-SPEC.md:280`) `K6`'s six arms to `K6`'s mint, and `K45`'s `x-cache` and `K26`'s peel arm to their rows' mints (`:255-268`) | agrees: twenty-nine values (⚑ *2026-11-22: sixteen until `E207`'s re-audit added `d-ratchet rs-node` and `d-ratchet rs-next`, each at 256, `docs/elements/specs/E207-domain-separator-SPEC.md:459`*; ⚑ *2026-11-23: eighteen until CP-103 added `g-log-link` 512, `g-log-agg` 128 and `d-log k` (×3) at 256 (`docs/elements/specs/E207-domain-separator-SPEC.md:694-698`), twenty-three until CP-108 added `d-epoch-mode m` (×3) and `d-child m` (×3) at 256 (`docs/elements/specs/E207-domain-separator-SPEC.md:1004-1007`); each basis in §7*). Each held arm joins the table by a revisit of this SPEC when it lands, and the totality row (§4, G3) reddens until it does |
| the strict site's lowering | rostered as `lowering-and-emit/LE34`, `E243`, for the signature forms (Q7, `:251`; `:283`) | that row is `lowering-and-emit/LE34`, `E243`. Its steps 1 and 2 are committed (`aff047bc`, `e81a2950`), and its gate, phase 46, is registered at `tools/test/run-tests.sh:410` with its front end and judge untracked in the working tree. `E243`'s ledger row still reads `design` (`docs/elements/ledger.md:496`). Measured with the released binary: `tools/test/samples/e243/p5_ctor_closed.prog`, a strict site at `(Tag (x-tag t128))`, and `s1_twoidx.prog`, two indices, each run and exit 4. A strict site handed a `t64` witness fails `load: type mismatch`. A lax site generic in `(0 t TagLen)` over `(Tag (x-tag t))` runs and exits 4 at `t128` and at `t64` | constrains: step 2's positive twin and its lax rows rest on `E243`, and `E243` is landed whole only when phase 46 is green and its rung moves. Step 2 waits on that, and step 1 does not touch it |
| a record field at a concrete term index | probe 6, `data-group: unknown name t128` (`:98`) | still refused at load: `(data Frame () (frame (tg (Tag (x-tag t128))) (body I64)))` reads `load: data-group: unknown name t128`. `E243` puts it out of scope (`docs/elements/specs/E243-lowering-at-concrete-type-index-SPEC.md:38-40`) and homes it in [[arcs/checker-core-arc]] beside `CK16`; the nearest open row is `checker-core/CK60` (`docs/arcs/checker-core-arc.md:678`), which names a global and not a constructor | agrees: no check here needs it, and §5 names the residue |
| the carrier for check 3 | `K36`'s label index, `(Tag k (x-tag t128))` (`:198-199`) | `E214`'s SPEC is `draft`, being written 2026-11-22 (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:6`), unaudited and unbuilt. `K36` Q2 fixes the label as the second index on every duplex output, and `E244` indexes each output `(… i u)` under `E214`'s brand and the label (`docs/arcs/parts/crypto-primitives-K19.md` Q17) | constrains: step 2 waits on `E214` built, and its module mutant's needle is written against `E214`'s built text |
| the tag producer for checks 3 and 4 | `K19`'s tags | `E244` step 3 builds `tag` under `x-tag t` and `name` under `x-name` (`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:174-178`), and lists `E212` among its waits (`:174`, `:192-193`) | constrains, and breaks a cycle: what `E244` step 3 reads from this element is `TagLen` and the table, which this SPEC's step 1 lands. Steps 2 and 3 here wait on `E244` step 3. So `E244` step 3's wait on `E212` is met by step 1. `E244`'s text reads "E212 and E214, each owing its SPEC and build" (`:192-193`), which taken whole is a cycle; the narrowing to `E212` step 1 is an owed revisit of `E244` (§5). `seal` is `E244` step 4 (`:195-209`), which waits on `E244` step 3, `crypto-primitives/K30` minted and built, and `records/author-calls.md:738`, `unreviewed`; step 4 here waits on it |
| the gate's form | `tools/test/crypto.sh`'s shell shape (`:285`) | ruled 2026-10-04: a judge is a `.chiral` raw module with its crossings from a `.port`, built and run natively (`records/author-calls.md:698`). The front end builds and judges nothing, as `tools/test/linear-record.sh:5-26` states | constrains: front end `tools/test/taglen.sh`, judge `prog/gate-taglen.chiral` |
| the build rule | no `lib/` module (`:286`) | the gate's files sit under `tools/test/` and `prog/`, and the judge is no part of the compiler's closure. `E207`'s closure count `chirality_blob_file "lib:prog" prog/compiler.prog \| grep -c '(module crypto/'` reads 0 (`docs/elements/specs/E207-domain-separator-SPEC.md:63`) | agrees: no compiler is rebuilt or promoted. Each step re-runs the count and also counts `gate-taglen`, each expected 0 |
| the phase number | one phase (`:272`) | `registration.sh` reddens a script on disk with no `run_phase` line (`docs/elements/specs/E207-domain-separator-SPEC.md:64`). Numbers are claimed by several lanes at once | constrains: step 1 takes the next phase number no spec, arc, gate or queue line claims at build time, grepped across `docs/`, `records/`, `tools/` and `.planning/`, and lands the script and its `run_phase` line in one commit |

- **Constraints carried into §3:** step 1 waits on `E207` built with `K19`'s
  revisit (`x-seal` at `TagLen`, the `d-commit` arm); the table covers every arm
  and a total `case` per sum enforces it; the native gate form; steps 2 and 3
  wait on `E214`, `E244` step 3 and `E243` landed, and step 1 waits on none of
  them; the `x-seal` rows wait on `E244` step 4, so they are step 4.
- **Refusals:** none. Every target admits Shape B. The design's site row for
  `x-seal`, its floor, and its table's `x-name`, `d-epoch` and `d-commit` were
  amended in place on 2026-11-22 (CP-81, `records/crypto-primitives.md`), the
  revisit `K19` named (`docs/arcs/parts/crypto-primitives-K19.md:253`, `:367`),
  and the table here matches it value for value.

### Prior art

The design's FD rows and pins carry it; no new query was run.

- **A 64-bit tag on a keyed duplex.** FD-95 (`records/findings.md:3629`, state
  OPEN) answers the research row the design owed at `:173` and Q5 (`:249`).
  Motorist's and Mennink's theorems carry the tag only as `S/2^τ` with `τ`
  free, admissible at 64 under `W = 64` (KEYAKV2:659, :997, :1329). SP 800-232
  (Ascon) and the OSCORE key-limits draft deploy 64-bit tags and cap failed
  verifications per key. FD-95 §4: no source analyses Keyak at `τ = 64`, and
  the support is the `τ`-generic term under an ideal permutation.
- **A published floor.** KMAC asks a risk analysis below 64 bits and forbids
  below 32 (AUSP800185:1227-1229); HMAC forbids below 32 (SP800107:675).
- **Length in the label.** Two lengths over one input are prefix-related unless
  the length rides the input (FIPS202:33-34), which is why check 4 exists.
- **Owed research, unpinned:** FD-95 §4's SpongeWrap proof (2011) and the
  full-state analysis of 2015. Neither bears on a step here; both are `K19`'s
  to pin before its gate reads 64.

## 3. Change plan (ordered, commit-sized)

No step touches `lib/` or the compiler's closure (§2, the build rule row). Each
module mutant runs over a scratch `cp -a lib` copy with one edit, refused unless
its needle occurs once and the file changes (`tools/test/linear-record.sh:24-25`).
The fixtures import `crypto/domain` and, from step 2, the keyed modules; every
deadline is the judge's.

### Step 1: the table and the floor. Waits on `E207` built with its revisit
- **Target:** new `tools/test/taglen.sh`; new `prog/gate-taglen.chiral`, entry
  `gate-taglen-main`; new `tools/test/samples/e212/table.chiral` and
  `tools/test/samples/e212/cover.chiral`; one `run_phase <N> "the output
  length as a security parameter (E212)" taglen.sh` line in
  `tools/test/run-tests.sh`.
- **Change:**
  - `table.chiral` prints one line per label value, `<arm> <L>`, read from
    `digest-bits`, `derive-bits` and `duplex-bits`: twenty-nine values (⚑ *2026-11-22: sixteen until `E207` added the two `d-ratchet` values*; ⚑ *2026-11-23: eighteen until CP-103, twenty-three until CP-108, §7*), `g-commit`,
    `g-seam-name`, `g-log-link`, `g-log-agg`; `d-link`, `d-route`, `d-slice` at each of the three `Aud`
    arms, `d-epoch`, `d-commit`, `d-ratchet rs-node`, `d-ratchet rs-next`, `d-log` at each of the three `LogKey` arms, `d-epoch-mode` and `d-child` at each of the three `NonceMode` arms; `x-seal t64`, `x-seal t128`, `x-tag t64`,
    `x-tag t128`, `x-keystream`, `x-wrap`, `x-name`. It holds no `case` over a
    sum.
  - `cover.chiral` holds one total `case` per sum (`DigestUse`, `DeriveUse`,
    `DuplexUse`, `TagLen`) returning the number of values that arm contributes,
    prints their total, and prints each `TagLen` arm with its `tag-bits`. It
    stands apart from `table.chiral`, so an arm added to a sum is refused here
    and leaves G1 scored, as `E207`'s N2 fixture does
    (`docs/elements/specs/E207-domain-separator-SPEC.md:128-133`).
  - The judge holds the site table as its expected column, each row citing its
    basis:

    | value | `L` | basis |
    |---|---|---|
    | `g-commit`, `g-log-link` | 512 | `records/author-calls.md:638`; `K50`; ⚑ *2026-11-23: `g-log-link`, the record's link, at `docs/elements/specs/E207-domain-separator-SPEC.md:696`, on `:638` as `docs/arcs/parts/crypto-primitives-K63.md:291` reads a log's head and as `:693` keeps a log at its grade, §7* |
    | `g-seam-name` | 192 | `:638` |
    | `d-link`, `d-route`, `d-slice a` (×3), `d-epoch`, `d-commit`, `d-ratchet rs-node`, `d-ratchet rs-next`, `d-log k` (×3), `d-epoch-mode m` (×3), `d-child m` (×3) | 256 | a derived key and the key-committing block, `docs/arcs/parts/crypto-primitives-K27.md:152`; `d-epoch` at `docs/elements/specs/E207-domain-separator-SPEC.md:279`; `d-commit` at `docs/arcs/parts/crypto-primitives-K19.md:204-206`; ⚑ *2026-11-22: `d-ratchet p`, a derived key, at `docs/elements/specs/E207-domain-separator-SPEC.md:459`* ⚑ *2026-11-23: `d-log k`, a derived key or node, at `docs/elements/specs/E207-domain-separator-SPEC.md:698`; `d-epoch-mode m` and `d-child m`, a derived key or node held as `Bytes32`, at `docs/elements/specs/E207-domain-separator-SPEC.md:1006-1007`; C5, `docs/arcs/parts/crypto-primitives-K35.md:219`, §7* |
    | `x-seal t64`, `x-tag t64` | 64 | `:637` application, `docs/arcs/parts/crypto-primitives-K27.md:141-143`; `docs/arcs/parts/crypto-primitives-K19.md:253` |
    | `x-seal t128`, `x-tag t128`, `g-log-agg` | 128 | `:637` application, `docs/arcs/parts/crypto-primitives-K27.md:144-147`; ⚑ *2026-11-23: `g-log-agg`, the fold, on `:637`'s tag rule, `docs/elements/specs/E207-domain-separator-SPEC.md:697`, `docs/arcs/parts/crypto-primitives-K63.md:1168-1172`, §7* |
    | `x-wrap` | 128 | `:637`'s rule, `docs/arcs/parts/crypto-primitives-K27.md:148` |
    | `x-name` | 128 | `:638`, `docs/arcs/parts/crypto-primitives-K27.md:149`; `docs/elements/specs/E207-domain-separator-SPEC.md:278` |
    | `x-keystream` | 0 | a stream, `docs/arcs/parts/crypto-primitives-K27.md:153` |

  - The front end builds both fixtures over `lib/` and over each step-1 mutant's
    scratch copy, and hands the outputs to the judge on stdin.
- **Gate rows:** P1, C1, G1, G2, G3 of §4; mutants T1 to T4, and T10 to T12 of §7 (⚑ *2026-11-23*).
- **Size:** S to M. Front end about 80 lines on `tools/test/linear-record.sh`'s
  layout, judge about 140, fixtures about 60 together, one phase line.
- **Waits on:** `E207` built with the revisit `K19` owes it.

### Step 2: the strict site refuses a shorter witness. Waits on step 1, `E214`, `E244` step 3, `E243` landed
- **Target:** `tools/test/samples/e212/` (four programs), the front end and the
  judge.
- **Change:**
  - `strict-neg`: a witness made by `E244`'s `tag` under `x-tag t64` within
    `E214`'s root callback, handed to a def whose signature names the label
    `x-tag t128` on `E214`'s output type. It must fail to load with `type
    mismatch`.
  - `strict-pos`: its twin under `x-tag t128`. It must load, lower and run to
    its pinned exit.
  - `lax-64`, `lax-128`: one def generic in `(0 t TagLen)` over the output at
    `x-tag t`, handed each length. Both must run to their pinned exit.
- **Gate rows:** G4, G5 of §4; mutants T5, T6.
- **Size:** S. About 50 judge lines and four short programs.
- **Waits on:** step 1; `E214` built; `E244` step 3 built; `E243` landed with
  phase 46 green, on which `strict-pos` and both lax rows rest (§2).

### Step 3: a short tag is no prefix of a long one. Waits on step 2
- **Target:** one fixture `tools/test/samples/e212/prefix.chiral`, the front end
  and the judge.
- **Change:** over one fixed key and one fixed message, the fixture prints
  `tag` under `x-tag t64` and under `x-tag t128`, as bytes. The judge asserts
  lengths 8 and 16, and that the 8 B value is not the first 8 B of the 16 B one.
- **Gate rows:** G6 of §4; mutant T7.
- **Size:** S. About 30 judge lines and a 30-line fixture.
- **Waits on:** step 2 (the same producers).

### Step 4: the seal rows. Waits on step 3 and `E244` step 4
- **Target:** two programs in `tools/test/samples/e212/`, `prefix.chiral`, the
  front end and the judge.
- **Change:**
  - `seal-neg`: a witness made by `E244`'s `seal` under `x-seal t64` within
    `E214`'s root callback, handed to a def whose signature names `x-seal t128`
    on `E214`'s output type. It must fail to load with `type mismatch`.
  - `seal-pos`: its twin under `x-seal t128`, which must load, lower and run to
    its pinned exit.
  - `prefix.chiral` gains `seal`'s tag under `x-seal t64` and `x-seal t128`
    over the same key and message; the judge asserts lengths 8 and 16 and that
    the 8 B tag is not the 16 B tag's first 8 B.
- **Gate rows:** G7, G8 of §4; mutants T8, T9, and T6 rerun.
- **Size:** S. About 40 judge lines, two short programs and 10 fixture lines.
- **Waits on:** step 3; `E244` step 4 built, which builds `seal`
  (`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:195-209`)
  and waits on `crypto-primitives/K30` minted and built and on
  `records/author-calls.md:738`; `E207` built with the revisit that puts
  `x-seal` on `TagLen`, the wait step 1 already carries.

## 4. Conformance gate

The design's four checks (`docs/arcs/parts/crypto-primitives-K27.md:272-282`)
are G1, G2, G4 and G6. G3 makes G1's enumeration total, G5 shows the lax site
lowers, and G7 and G8 carry checks 3 and 4 to `x-seal`, which reads `TagLen`
since `K19` Q9. The fixtures print and assert nothing; the judge asserts.

| row | step | checks | mutant |
|---|---|---|---|
| P1 | 1 | KEYAKV2's sha256 equals its `.meta`, and `:659` holds "τ is the tag length in bits" | none; a pin row |
| C1 | 1 | the closure count over `prog/compiler.prog` reads 0 for `(module crypto/` and for `gate-taglen` | none; a measurement |
| G1 | 1 | each of `table.chiral`'s twenty-nine lines (⚑ *2026-11-23: sixteen before CP-92, eighteen before CP-103, twenty-three before CP-108*) equals the judge's table | T1, T2, T10 to T12 (⚑ §7) |
| G2 | 1 | `cover.chiral` loads, and prints exactly two `TagLen` arms, each `tag-bits` at 64 or more | T2, T3 |
| G3 | 1 | `cover.chiral`'s total equals G1's line count, 29 (⚑ *2026-11-23: 16 before CP-92*) | T4 |
| G4 | 2 | `strict-neg` fails to load with `type mismatch`; `strict-pos` runs to the pinned exit | T5, T6 |
| G5 | 2 | `lax-64` and `lax-128` run to the pinned exit | T6 holds them; a refusal at the lax site reddens it |
| G6 | 3 | `tag`'s 8 B output is 8 B, its 16 B output 16 B, and the first is no prefix of the second | T7 |
| G7 | 4 | `seal-neg` fails to load with `type mismatch`; `seal-pos` runs to the pinned exit | T8, T6 |
| G8 | 4 | `seal`'s 8 B tag is 8 B, its 16 B tag 16 B, and the first is no prefix of the second | T9 |

Mutants. Each is run; each reddens the rows named and holds the rest.

- **T1** `duplex-bits`'s `x-wrap` arm made 64, in scratch `crypto/domain`. G1
  red on `x-wrap` alone.
- **T2** `tag-bits t64` made 32. G1 red on the two `t64` lines, and G2 red: an
  arm below 64.
- **T3** a third arm `t32` added to `TagLen`, with `tag-bits t32` at 32, so the
  module loads. `cover.chiral` is refused `non-exhaustive case` and G2 reads
  that diagnostic. `table.chiral` still loads, so G1 holds.
- **T4** an arm `x-extra` added to `DuplexUse` with its `duplex-bits` and
  `enc-duplex` cases, so the module loads. `cover.chiral` is refused and G3
  reads it; G1 holds, which is the hole G3 closes.
- **T5** `strict-neg`'s site made generic in `t`, a fixture variant: it loads,
  and G4 goes red.
- **T6** the label index dropped from `E214`'s keyed output type, or held at
  one fixed label, in scratch `lib/`; needle written against `E214`'s built
  text. `strict-neg` loads, so G4 goes red, and from step 4 `seal-neg` loads,
  so G7 goes red. Lax rows hold.
- **T7** `enc-duplex`'s `x-tag` arm written with `left-encode 128` in place of
  the length, in scratch `crypto/domain`, with `duplex-bits` untouched. The two
  labels match and `τ` still differs, so the 8 B tag is the 16 B tag's first
  8 B. G6 red; G1 to G3 hold, since they read `duplex-bits`. If T7 leaves G6
  green at build, the row is aimed at a guess and the step stops.
- **T8** `seal-neg`'s site made generic in `t`, a fixture variant: it loads,
  and G7 goes red. The released binary loads and runs such a site at `t64`
  and at `t128` today (§4 audit record).
- **T9** T7's edit on `enc-duplex`'s `x-seal` arm. G8 red; G6 and G1 to G3
  hold. If T9 leaves G8 green at build, step 4 stops as T7's step does.

- **Baseline:** no `tools/test/taglen.sh`, no `prog/gate-taglen.chiral`, no
  `tools/test/samples/e212/`, no phase line.
- **Expected:** after step 1, P1, C1, G1 to G3 `ok`, T1 to T4 and T10 to T12 (⚑ §7) red on their rows;
  after step 2, G4 and G5 `ok`, T5 and T6 red; after step 3, G6 `ok`, T7 red;
  after step 4, G7 and G8 `ok`, T8, T9 and T6 red on their rows.
  `registration.sh` stays green.
- **Named phase:** "the output length as a security parameter (E212)",
  `taglen.sh`, at the number step 1 claims.
- **Done when:** `tools/test/run-tests.sh` dispatches `taglen.sh` and it prints
  every row `ok` with all twelve mutants run (⚑ *2026-11-23: nine before §7*), each reddening exactly its rows.

## 5. Residue and links

- **Deliberately unbuilt:**
  - each consumer's site-to-label choice: `crypto-primitives/K47` (the frame at
    `x-seal t64`, the parcel at `x-seal t128`), `K45` and `K46` (`x-tag t128`).
    Each owns its gate row.
  - the per-site application at `records/author-calls.md:637`, which stands for
    the author's veto. This SPEC restates it and decides none of it.
  - a forged witness by direct constructor call: GAP-28, `enforcement/N54`,
    `open`, unminted, after `enforcement/N53` (`E331`, audited, unbuilt). Until
    both land, G4 holds over values made through the modules only.
  - a record field at a concrete data-term index (probe 6): the
    [[arcs/checker-core-arc]] row `E243` names beside `CK16`; `CK60` covers a
    named global and not a constructor, so the row may be owed.
  - `K47`'s window identifier under its own label: `K47`, unminted, and a new
    arm in `E207` when it mints.
  - the arms `E207` holds unwritten: `d-stage s` at 256
    (`docs/elements/specs/E207-domain-separator-SPEC.md:280`), `K6`'s six,
    `K45`'s `x-cache` and `K26`'s peel arm (`:255-268`). Each joins G1's table
    and G3's count by a revisit of this SPEC when it lands (⚑ *2026-11-23: `K6`'s `g-leaf` and `g-node` at 384 on `records/author-calls.md:693`, `g-root` at 192 on `:638`, §7*).
  - a bank for the output length as a security parameter
    (`docs/arcs/parts/crypto-primitives-K27.md:41-48`).
  - FD-95 §4's unpinned proofs: `K19`'s research before its gate reads 64.
- **Owed revisits, not this run's:** (⚑ *2026-11-23: `E207`'s landed as CP-83, `docs/elements/specs/E207-domain-separator-SPEC.md:97-98`; `E244`'s stands*) `E207`'s SPEC for `x-seal` on `TagLen` and
  the `d-commit` arm, which `K19` owes (`docs/arcs/parts/crypto-primitives-K19.md:366-367`)
  and on which steps 1 and 4 wait; `E244`'s SPEC, whose step 3 waits on
  "E212 ... owing its SPEC and build"
  (`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:192-193`),
  to read `E212` step 1, since steps 2 to 4 here wait on `E244` steps 3 and 4.
  The design's revisit landed as CP-81 (`records/crypto-primitives.md`).
- **Follow-on:** `E207` (with its revisit), `E214`, `E243`, `E244` steps 3 and
  4; roster rows `crypto-primitives/K30`, `K45`, `K46`, `K47`, `K50`.
- **Related:** [[arcs/crypto-primitives-arc]], [[arcs/parts/crypto-primitives-K27]],
  [[arcs/parts/crypto-primitives-K19]], [[arcs/parts/crypto-primitives-K36]],
  [[elements/specs/E207-domain-separator-SPEC]],
  [[elements/specs/E243-lowering-at-concrete-type-index-SPEC]],
  [[elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC]].

## 6. SPEC audit, 2026-11-22

**AUDITED**, no FLAG. Eleven FIXes. Read at `4dcf8e20`. Nine probes with the
released `bin/chirality` (`bin/chirality-bin` of 2026-11-22 16:19) in a
scratch folder, not kept: `tools/test/samples/e243/p5_ctor_closed.prog` and
`s1_twoidx.prog` exit 4; over `(data Use () (x-tag (t TagLen)) (x-seal (t TagLen)))`
and `(data Tag ((u Use)) (tag (v I64)))`, a strict site at `x-tag t128`
handed a `t64` witness reads `load: type mismatch` and its `t128` twin exits
4; the same strict pair at `x-seal` reads `load: type mismatch`; a site
generic in `(0 t TagLen)` over `(Tag (x-tag t))` exits 4 at `t64` and at
`t128`, which is T5's and T8's premise, and handed `t128` with a `t64`
witness reads `load: type mismatch`; the record field probe 6 reads
`load: data-group: unknown name t128`.

- **Citation truth.** The design lines, `E207` SPEC `:6`, `:57`, `:63`, `:64`,
  `:97-98`, `:102`, `:119`, `:128-133`, `:278-280`, `K19` `:253`, `:366-367`
  and Q17, `E244` `:174-178`, `:192-193`, `E243` SPEC `:38-40`, ledger `:496`,
  `run_phase 46` at `tools/test/run-tests.sh:410` (committed), `aff047bc` and
  `e81a2950` as `E243` steps 1 and 2, `checker-core-arc.md:678`,
  `records/author-calls.md:637`, `:638`, `:698`, FD-95 at
  `records/findings.md:3629`, and KEYAKV2:659 hold. FIX: the design side of
  four §2 rows (`x-seal`, the keyed name, the added arms, the lowering) was
  written before CP-81 amended `K27` in place; each now cites the amended
  lines, and the constraints and refusals no longer name that revisit as
  owed. FIX: G1's basis cites `K27.md:152` and `:149`, and `d-commit` at
  `K19.md:204-206`. FIX: `E214`'s SPEC is `draft`, not unfilled. FIX:
  `linear-record.sh`'s "builds and judges nothing" is at `:5`.
- **Code-forces honesty.** The sixteen values (⚑ *2026-11-22: eighteen since `E207`'s re-audit, nine derived with the two `d-ratchet` values*; ⚑ *2026-11-23: twenty-nine since CP-108: four digest, eighteen derived, seven duplex, §7*) match the amended table row
  for row: two digest, seven derived, seven duplex, and `K47`'s identifier
  carries no label. FIX: §2 now names the arms `E207` holds unwritten
  (`d-stage s`, `K6`'s six, `x-cache`, `K26`'s), and §5 sends each to a
  revisit of this SPEC. FIX: `E244`'s text waits on `E212` "owing its SPEC
  and build", which taken whole is a cycle with steps 2 to 4 here; §2 states
  that step 1 meets it and §5 names the `E244` revisit that narrows it.
- **Plan sizing.** FIX, the one that matters: steps 2 and 3 used `seal` for
  the `x-seal` rows while waiting on `E244` step 3, which builds `tag` and
  `name` alone. `seal` is `E244` step 4, behind `crypto-primitives/K30`
  (`designed`, unminted) and `records/author-calls.md:738` (`unreviewed`).
  The `x-seal` rows are now step 4 with that wait stated, so the `x-tag`
  rows do not wait on an author call. Each step is one commit and none
  touches `lib/` or the compiler's closure.
- **Gate soundness.** Every row names a run mutant or is a pin or a
  measurement. FIX: the step-4 rows G7 and G8 carry T8 and T9, T7 is split
  from T9, T6 reddens G7 too, and the expected list and the done line count
  nine mutants. T6's needle stays written against `E214`'s built text, and
  T7 and T9 stop their step if the prefix rows stay green.
- **Residue.** Every `E#` named is minted: `E207`, `E214`, `E217`, `E243`,
  `E244`, `E331`. `enforcement/N53` is `specced` as `E331`, `audited`;
  `enforcement/N54` is `open`, unminted. FIX: §5 names `E207`'s revisit,
  owed by `K19` and waited on by steps 1 and 4, and `E244`'s.
- **Prior art.** §2 carries FD-95 and the published floors; no new query.
- **Standing order.** Nothing here is implemented until memopts finishes;
  every wait is stated as a wait.

## 7. Revisit, 2026-11-23: against `E207`'s eleven new values (CP-103, CP-108)

The trigger is `docs/elements/specs/E207-domain-separator-SPEC.md` as its
final audit left it, `audited` (`:6`, §11 `:1200-1338`): eighteen arms,
twenty-nine values, eight sums (`:1069-1084`). Its §8 (`:686-766`) adds
`g-log-link` at 512, `g-log-agg` at 128 and `d-log k` at 256 for `E415`
(`:696-698`); its §10 (`:996-1199`) adds `d-epoch-mode m` and `d-child m` at
256 for `E414` (`:1006-1007`), and lists this SPEC's owed lines
(`:1140-1150`). Two rulings land on the same lines:
`records/author-calls.md:693`, ruled (b) on 2026-11-23, and
`records/author-calls.md:825`, ruled (a) on 2026-11-23.

### 7.1 The eleven lines and their bases

Each value joins G1's table on the row of its `L` (`:126`, `:128`, `:130`).
The judge's table keeps eight rows; `table.chiral` prints twenty-nine lines:
four digest, eighteen derived, seven duplex.

| value | `L` | basis | holds |
|---|---|---|---|
| `g-log-link` | 512 | `records/author-calls.md:638` puts collision on its own carrier at the full 64 B. `docs/arcs/parts/crypto-primitives-K63.md:291` (question 7) reads the head `(n, link_n)` as that carrier: its writer could otherwise build two histories under one head before anchoring. `records/author-calls.md:693` states the same case as ruled: a log's operator builds both histories and nothing else guards a fork, so each log sits at the length its grade owes | yes |
| `g-log-agg` | 128 | `records/author-calls.md:637`'s application names *"the record"* at 16 B, which `docs/arcs/parts/crypto-primitives-K63.md:290` (question 6) applies to the fold `μ`. The fold's inputs `t_j` are secret to every party below t, so a forged `μ` is a 2^-128 guess (`docs/arcs/parts/crypto-primitives-K63.md:1168-1172`) | yes, for forgery. `:637` sizes a tag and states nothing about collision; the collision side rests on `K63`'s argument (§7.3). `:637`'s per-site application stands for the author's veto, as §5 already carries |
| `d-log lk-start`, `d-log lk-seal`, `d-log lk-mac` | 256 each | a derived key or node of 32 B: `docs/arcs/parts/crypto-primitives-K27.md:152` (goal condition 4's post-quantum key, `K4`'s 32 B out) and C5, every `DeriveUse` arm at 256 (`docs/arcs/parts/crypto-primitives-K35.md:219`). `lk-start` gives the chain's start `Ratchet` from the ceremony root (`docs/arcs/parts/crypto-primitives-K63.md:425`); `lk-seal` and `lk-mac` give `K_i` and `M_i` from the step's `Node` (`docs/arcs/parts/crypto-primitives-K63.md:424`) | yes |
| `d-epoch-mode nm-duplex`, `nm-chacha`, `nm-parent` | 256 each | the same basis. `nm-duplex` and `nm-chacha` give the sealing key at their mode, `nm-parent` the parent node, each over the link `Node` and the 16 B epoch (`docs/elements/specs/E207-domain-separator-SPEC.md:1006`, `:1220-1224`) | yes |
| `d-child nm-duplex`, `nm-chacha`, `nm-parent` | 256 each | the same basis. Each gives a child `Key` over the parent form's `Node` and the token's 8 B; `nm-parent` derives a `Key` no open spends (`docs/elements/specs/E207-domain-separator-SPEC.md:1007`, `:1016`) | yes |

Every output under the nine derived values is 32 B by `derive`'s `Bytes32`
(`docs/elements/specs/E206-keccak-sponge-SPEC.md:360`, read at
`docs/elements/specs/E207-domain-separator-SPEC.md:1218`). The 256 on those
lines is a key's strength, and no collision property rests on them.

### 7.2 What `records/author-calls.md:693` will owe here

No line of this SPEC states a chaining value's length. The two 512 lines are
`g-commit`, a commitment (`docs/arcs/parts/crypto-primitives-K27.md:151`), and
`g-log-link`, a log's link, which `:693` keeps at its log's grade. §5 counts
`K6`'s six held arms without a length (`:265-268`). Nothing here assumes 512
for a chaining value.

When `K6` mints and `E207` writes its three `DigestUse` arms (tags 2 to 4,
`docs/elements/specs/E207-domain-separator-SPEC.md:233-235`, from
`docs/arcs/parts/crypto-primitives-K6.md:413-415`), a revisit of this SPEC owes:

| value | `L` | basis |
|---|---|---|
| `g-leaf`, `g-node` | 384 | `records/author-calls.md:693` (b): a value tree's chaining value at 48 B, the shortest length a published bound carries to the seam name's 192 bits; FD-134 (`records/findings.md:4410`), indifferentiability at q^2/2^(n+1) (SOUNDTREE:20-21) |
| `g-root` | 192 | `records/author-calls.md:638`, the seam name, `docs/arcs/parts/crypto-primitives-K6.md:415` |

A log's tree takes arms of its own at its grade's length (`:693`), none of them
designed: `docs/arcs/parts/crypto-primitives-K63.md:299` (question 15) leaves
consistency proofs to `K6` and `K42`'s unopened witnessed-log row. Each such
arm owes a line here when it mints, and a log whose head nothing else guards
takes `g-log-link`'s basis. G1 and G3 grow by those lines and that count.

### 7.3 Collision wording under `records/author-calls.md:825`

This SPEC stated no collision property before this section. Where a line
here says what a length buys against collisions, the form is `:825` (a)'s: a
bound under the random-permutation assumption, min(d/2, 256) bits for
SHAKE256 at d output bits (FIPS202:32, read in `:825`'s correction against
FD-253, `records/findings.md:7002`).

| value | `L` | collision bound, random-permutation assumption | what carries it |
|---|---|---|---|
| `g-commit`, `g-log-link` | 512 | 2^256 | the line's whole reason (`:638`) |
| `g-leaf`, `g-node`, when written | 384 | 2^192 | not the line's reason: a value's collision guard is `g-commit` (`:638`, `:693`); the line rests on substitution at about 192 bits (FD-134) |
| `g-seam-name` and `g-root` | 192 | 2^96 | the publisher's limit `:638` states and `:693` keeps for a taking that checks the name alone |
| `g-log-agg` | 128 | 2^64 | reaches no attacker: building two folds to one `μ` takes the secret `t_j` (`docs/arcs/parts/crypto-primitives-K63.md:1170-1172`) |

### 7.4 Counts, rows and mutants

Twenty-nine values, the figure on `:55`, `:110`, `:200`, `:202` and `:314`.
`:200` and `:202` read sixteen from CP-92 on; each now carries the history in
its ⚑.

A value emitted at the wrong length reddens G1: `table.chiral` prints the arm's
`L` from its length function and the judge compares it with the table. The
edits `E207` scores on its own G1, M21 to M23, M31 and M32
(`docs/elements/specs/E207-domain-separator-SPEC.md:947-954`, `:1128-1131`),
redden G1 here on exactly the edited arm's lines. T1 and T2 aimed G1 at
`duplex-bits` and `tag-bits` alone, so three mutants aim it at the other two
length functions and at the first 128-bit digest. Step 1 holds them, in
scratch `crypto/domain`, one token each:

- **T10** `digest-bits`'s `g-log-link` case returns 256 (`E207`'s M21). G1 red
  on `g-log-link` alone; `g-commit` holds, so the row reads each digest arm.
  This is the halving `:638` refuses for a carrier of collision.
- **T11** `digest-bits`'s `g-log-agg` case returns 64. G1 red on `g-log-agg`
  alone; G2 holds, since it reads `TagLen`'s arms only. `g-log-agg` carries no
  `TagLen`, so its floor is G1's table value, as for `x-wrap` and `x-name`
  (`docs/arcs/parts/crypto-primitives-K27.md:158`), and T11 is what shows it.
- **T12** `derive-bits`'s `d-child` case returns 128 (`E207`'s M32). G1 red on
  the three `d-child` lines alone; G2 and G3 hold.

Twelve mutants, T1 to T12. Step 1 holds T1 to T4 and T10 to T12; step 2 T5
and T6; step 3 T7; step 4 T8, T9 and T6 rerun.

### 7.5 `cover.chiral` takes no `LogKey` or `NonceMode` case

`cover.chiral` is the totality check: an arm added to a use sum must be
refused before G1 is scored (`:115-120`). `TagLen` has a case there because a
`TagLen` value moves `L` through `tag-bits`, so a new arm is a new length that
needs a line and a floor (T3). `LogKey` and `NonceMode` leave `L` where the arm
puts it: `derive-bits` reads 256 for `d-log`, `d-epoch-mode` and `d-child`
whatever the field (`docs/elements/specs/E207-domain-separator-SPEC.md:103`).
The `DeriveUse` case counts three for each of the three arms. The separator's
auditor reads it the same way (`docs/elements/specs/E207-domain-separator-SPEC.md:1331-1333`).

Measured 2026-11-23 through `bin/chirality run` at 512 MB, over a scratch
module of the eight sums as `E207` leaves them and the three counting cases:
probe one exits 29, which is 4 + 18 + 7; probe three, the `d-child` arm
dropped from the `DeriveUse` case, fails `load: non-exhaustive case`, G3's
refusal. Probe two adds a fourth `NonceMode` arm and leaves the cases as they
were: it exits 29. A fourth field value is therefore a value G3's count does
not see, the property `Aud` and `RStep` have carried since this SPEC's audit
and `E207`'s N2 shares (`docs/elements/specs/E207-domain-separator-SPEC.md:128-133`).
Its length is its arm's, already on a line, so no length goes unstated.

### 7.6 The waits on `E207`

`K19`'s revisit of `E207`, which steps 1 and 4 wait on (`:64-65`, `:140`,
`:186-187`), landed as CP-83: `x-seal (tlen TagLen)` and `d-commit` at
`docs/elements/specs/E207-domain-separator-SPEC.md:97-98`. Those waits read
`E207` built. `E207` step 1 waits on no element
(`docs/elements/specs/E207-domain-separator-SPEC.md:119`).

### Prior art

FD-134 (`records/findings.md:4410`) pins the one published bound for a tree
with truncated chaining values, which `:693` (b) rests on. FD-253
(`records/findings.md:7002`) pins the sponge's collision bound as a bound in a
random-permutation model, with FIPS202:32's min(d/2, 256), which `:825` (a)
adopts. No new query ran.

The SPEC reads `draft` until a bounded SPEC re-audit of this section and its
⚑ lines: `:6`, `:7`, `:53`, `:55`, `:110-112`, `:126`, `:128`, `:130`, `:137`,
`:200`, `:202`, `:240`, `:247`, `:268`, `:272`, `:314`. Lines 1 to 339 keep
their numbers.
