---
element: E401
slug: unsigned-grant-sixteen-bearer-bytes
title: "**The unsigned grant: sixteen bearer bytes the endpoint chose, naming no holder, compared in constant form**"
design: arcs/parts/shrednet-SN25.md
status: audited
updated: 2026-11-22
---

# E401 SPEC: **The unsigned grant: sixteen bearer bytes the endpoint chose, naming no holder, compared in constant form**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/shrednet-SN25.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Written text-level on 2026-11-22 at `309fac10`. Builds and probes are on hold on
this VM, so no compiler and no `tools/contain/contain.sh` ran for this SPEC.
Every claim in §2 is a citation or a reading of source; every count, red set
and probe reading below is **predicted** and is measured by the build run at
the step that names it. No row here is marked measured.

## 1. Deliverable

- **After this runs:** `lib/protocol/shrednet/grant.chiral` holds
  `(data Grant ((g CryptoForm)) (grant (bs Bytes)))`, the constant
  `grant-crypto-form`, `grant-width` 16, `grant-of` answering `some` at exactly
  16 B and `none` otherwise, `grant-bytes` the one exit, and `grant-same`,
  which answers false unless both operands hold 16 B and then calls
  `lib/crypto/poly1305.chiral`'s `tag-eq`. `grant-bytes` and `grant-same` take
  the index erased and first, so `E381` stays generic in `g`. Phase 181
  (`tools/test/grant.sh`, judged by `prog/gate-grant.chiral`) holds equality, a
  differing byte 0 and byte 15, `grant-of` at widths 0, 15, 16 and 17,
  `grant-same` false over hand-built operands of widths 0, 5, 15 and 17, the
  one exit's bytes, the grant unrestricted inside an `E27` map, a grant at
  `secure` refused at load, the module under an empty port set, the compare's
  form (`grant-same` names `tag-eq`, the module names no byte reader), and the
  census of `grant-bytes` sites. Fourteen mutants are run on pinned red sets.
- **Chosen shape:** Shape A with sub-fork A1, sixteen bearer bytes,
  unrestricted, compared by `tag-eq` behind a width guard
  (`docs/arcs/parts/shrednet-SN25.md` §5, `:188-193`, questions 1 to 12 at
  `:197-208`; the face at `:121-131`).
- **Non-goals:** where the endpoint holds the grants it accepts
  (`shrednet/SN27`); the introduction that carries a grant and dropping on a
  false verdict (`shrednet/SN22`); revocation (`shrednet/SN26`); the secure
  form, its byte source and the proof without revealing (`shrednet/SN35`); the
  constant-time property below the source form (`crypto-primitives/K54`,
  `E60`); where `tag-eq` lives (`crypto-primitives/K58`); kept constructors
  (`enforcement/N54`); the canvas side (`canvas/G7`). No printed form (design
  question 9). No edit to `lib/crypto/`. No compiler change.

## 2. What the code forces

Read at `309fac10` against the pack bundle for `E401`, with narrow greps.

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `lib/crypto/poly1305.chiral:232-239`, `te-fold` and `tag-eq` | `grant-same` calls `tag-eq` over the two unwrapped byte strings (question 3) | `tag-eq` is `(-> Bytes Bytes Bool)`, pure, no index, `(te-fold a b 0 0)`; `te-fold` folds `bor` of `bxor` of `pl-at` pairs while `i < 16` and tests `(=i acc 0)` once (`:234-236`) | agrees |
| `lib/crypto/poly1305.chiral:27-31`, `pl-at`; `:234` | a short operand reads zeros past its end; a long one is read to index 15 alone | as cited: `pl-at` answers 0 at an index at or past `blen`, and the loop stops at 16. `aead-open` passes two 16 B operands by construction (`:248-253`) | agrees: the width guard is the shape that closes both |
| `lib/crypto/poly1305.chiral:16-22`, `lib/crypto/chacha.chiral:15-19` | importing `crypto/poly1305` charges no crossing (Shape A costs) | each imports `prelude/prelude` alone beside chacha and binds no extern; 259 and 197 lines (`wc -l`), so every blob importing the grant carries 456 lines of ChaCha20 and Poly1305 until `shrednet/SN30` brings the module in for the seal (`docs/arcs/shrednet-arc.md:198`) | agrees; row A1 holds it under an empty port set, mutant K12 reds it; Step 2's size cost reads the bytes it adds |
| the composite's names: poly1305's and chacha's 49 top-level names and five arms | `E342`'s check passes over a composite holding them (probe P1) | `E342` judges names defined under `lib/protocol/shrednet/` against every other site (`docs/elements/specs/E342-shrednet-name-check-every-name-SPEC.md:18-26`), so poly1305's names are no subject of it. Two of them have a second top-level site elsewhere: `OpenR` at `lib/module/resolve.chiral:217`, `St` at `lib/lowering/upper/lower.chiral:124` and `prog/demo/tomodachi.chiral:47` (grep of `def`, `declare`, `data`, `extern`, `porttype` heads and arm heads over `lib/` and `prog/`). No shrednet module and no fixture here imports those three | **constrains:** none of this element's fixtures imports a compiler or demo module; whether one composite may hold both `St`s is unmeasured, and is a consumer's question, named in §5 |
| `lib/protocol/shrednet/crypto-form.chiral` (`E341` Step 2, `docs/elements/specs/E341-security-index-every-shrednet-values-SPEC.md:138-154`) | built before this element (design §6 "Depends on") | absent at `309fac10`; `E341`'s SPEC is audited and unbuilt; `run_phase 138` is absent from `tools/test/run-tests.sh` | **constrains:** Step 0 refuses to start until `E341` has landed |
| `E342`'s name check, Phase 139; reserved lists `docs/elements/specs/E342-shrednet-name-check-every-name-SPEC.md:148-162` | the module's names are free | `git grep` over `.chiral`, `.prog`, `.port`, `.sh`, `.manifest` finds no site of `Grant`, the arm `grant`, `grant-crypto-form`, `grant-width`, `grant-of`, `grant-bytes`, `grant-same`, `gate-grant`, `grant.sh`, `grf-` or `ggr-`. The `grant-` names in `prog/prapanca/` are other spellings (`grant-for` at `prog/prapanca/chatter/turn.chiral:634`, `grant-get`, `grant-has`, `grant-ok`, `grant-len`, `grant-has-key`). No component is reserved and no whole name a reserved bare word. `run_phase 139` is absent | **constrains:** Step 0 refuses to start until `E342` has landed, and re-runs this grep |
| `E385`'s `mark` module, probe P1's third import | P1 loads a module importing `crypto-form`, `crypto/poly1305` and `mark` | `E385` is SPEC draft and unbuilt (`run_phase 174` absent); this module imports no `mark`. `E381`'s step 0 already requires both `E385` and this element landed (`docs/elements/specs/E381-router-hop-way-fields-hoptable-SPEC.md:118-128`) | **constrains:** P1 runs its full form in Step 2 when `E385` has landed at the build's HEAD; otherwise its `mark` half is a row of `E381`'s step 0, recorded in §5. This element does not wait on `E385` |
| `E381`'s face, `docs/elements/specs/E381-router-hop-way-fields-hoptable-SPEC.md:171`, `:219-221`, row N `:77` | `(Grant g)` unrestricted, compared by an equality taking the index erased and first | `joined-gated` holds `(List (Pair (Grant g) (Route (Hop r))))` inside an `E27` map; `hop-table-way-gated` takes the first pair "whose grant is equal by `SN25`'s equality"; row N takes the spelling from here, and step 0 confirms it (`:125-128`) | agrees. Step 0 confirms `(grant-same g x y)`, `Grant` and `grant-crypto-form` in `lib/protocol/shrednet/grant.chiral`, and `run_phase 181`, as this SPEC builds them |
| `lib/evidence/user-refusal.chiral:45-49`, `:57-58`, `:61-62`; `tools/test/user-refusal.sh:62` | a shrednet module naming `tag-eq` draws no `E219` refusal | the reference refusal reads crypto extents alone (`ur-crypto?`) and their references; a shrednet key is no crypto extent, and poly1305's own references are unchanged. The word refusal reads every declared name's segments against `ur-words` (`:61-62`: user, principal, identity, permission, holder, acl), and no name this element defines (the module's seven, `grf-`, `ggr-`, `grant-bytes-entries`) carries one. Phase 44's live set is `prog/*.prog`, `prog/samples/*.prog`, `tools/test/samples/*.prog`, `tools/test/samples/*.chiral` and `lib/crypto/*.chiral`: the judge here is a `prog/*.chiral` and the fixtures sit one directory down | agrees |
| `tools/test/crypto.sh` (Phase 31) | untouched | it imports `crypto/poly1305` in its own heredoc'd roots (`:150-153`) and censuses no importer of it; no gate under `tools/test/` or `prog/gate-*` names `tag-eq` or `crypto/poly1305` | agrees. Mutants K6 and K7 edit a scratch copy of `poly1305.chiral` only: the needle `(case (<i i 16)` occurs once in it, and `(te-fold a b 0 0)` once |
| `E341`'s census, Phase 138 (`docs/elements/specs/E341-security-index-every-shrednet-values-SPEC.md:27-36`) | `Grant` takes `CryptoForm` first; one four-item constant | the one data takes `(g CryptoForm)` first; the module's one `insecure` atom is the body of `(def grant-crypto-form CryptoForm insecure)`; the header spells no `insecure` | agrees. Fixtures and judge spell no `insecure` |
| a constructor bound by `let`; `E385`'s measurement (`docs/elements/specs/E385-insecure-mark-values-address-typed-SPEC.md:67`, the face row) | none | a constructor bound by `let` has no expected type to take its index from (`load: cannot infer type parameters`); a constructor under `some` at a declared result type needs no annotation | **constrains:** every hand-built grant in a fixture is written `(the (Grant grant-crypto-form) (grant b))`; `grant-of`'s `(some (grant b))` stands bare |
| linearity, `docs/definitions/status-ledger.md:210` (`E242`) | an ω `Bytes` field makes `Grant` unrestricted (question 4) | a data is linear when a field carries quantity 1; an unannotated field is ω, as `E385`'s `mark-digest` field is | agrees; row U1 holds it, mutant K11 reds it. Under K11 the module's own face refuses: `grant-same` and `grant-bytes` bind `(Grant g)` at an unannotated domain, and `E242` refuses a binder of a linear type at ω or 0. So K11 reds every row whose child compiles the module, not U1 alone (predicted; if an unannotated domain is read at 1 and the module loads, the set is U1 alone, and the build records which) |
| `lib/prelude/map.chiral:19`, `:23`, `:86`, `:99`; `lib/prelude/ord.chiral` | P2's `E27` map | `Map K V` over `(type 0)`, `m-empty`, `m-lookup` and `m-insert` taking a `(-> K K Ord)` comparator | agrees: U1 keys an `I64` by `i64-cmp` |
| totality; `E381` row M (`docs/elements/specs/E381-router-hop-way-fields-hoptable-SPEC.md:76`) | none | `te-fold` counts an index up to 16; whether the totality check reads that as a measure is unmeasured. `E381` already refuses `(total)` for every blob holding its module | **constrains:** no fixture here carries `(total)`; §5 names the limit |
| the port gate; `E385`'s K6 (`docs/elements/specs/E385-insecure-mark-values-address-typed-SPEC.md` §4, K6 row) | the grant composite compiles under an empty port set | `E385` measured that importing `protocol/render` alone charges `put`: `profile (ports): def render-to-ansi-full-faces names crossing put outside the port set of profile mkf-p` | **constrains:** A1 judges the compile alone; K12 adds the `protocol/render` import |
| `MAP.md:110-131`, the `lib/` tree block | one `MAP.md` row (design §6 size) | `MAP.md` lists directories, and the `shrednet/` line is `E341`'s Step 2 | **constrains:** no `MAP.md` line here |
| fixture and judge names, `tools/test/arity.sh:39-44` | none | three censuses grep `lib prog tools` for `^\((def\|data\|declare) <name>` | **constrains:** fixtures take `grf-`, the judge `ggr-`; neither has a site |
| the fixture directory, `tools/test/user-refusal.sh:62` | `tools/test/samples/e401/` | Phase 44 compiles top-level samples alone | agrees |
| the census form; `lib/evidence/gate-judge.chiral:296-300`; `lib/surface/sexp.chiral:12-16` | a census of `grant-bytes` sites against a residue naming `SN22`'s encoder (position row 6) | `E341`'s audited form and `E385`'s N1 (`GjEntry`, `gj-residue`, keys `<path>:<head>:<name>:<i>` repo-relative, a `CR-<name>-<n>` row under `--record`). The reader returns a string literal as `s-str` and an atom as `s-sym`, so a needle held as a `Str` literal is no site | **constrains:** N1 on that form, residue `tools/test/census/grant-bytes.chiral`, list `grant-bytes-entries`, empty; the judge, a file under `prog/` and so in the walk, spells `grant-bytes` only as a `Str` literal |
| the registration witness, `prog/gate-registration.chiral:31-38` | none | every judge is named by a `judge_build` call or the one assignment it reads | **constrains:** one `JUDGE=` line, as `tools/test/route.sh:39` |
| the compiler closure | no generation | the module, its fixtures and the judge are leaves: no module under `lib/lowering/`, `lib/typing/`, `lib/surface/`, `lib/module/`, `lib/prelude/` or `lib/evidence/` imports a `protocol/` module (`E385` §2 closure row) | agrees: the promoted binary compiles them and nothing is promoted |
| `tools/test/run-tests.sh`, the phase | one phase line | `run_phase` lines reach 165; SPECs claim up to 182: `E381` 180, `E390` 182, and 181 twice: this SPEC at `16e18d7c` (10:13:15) and `E387` (`docs/elements/specs/E387-every-lambda-literal-lifted-global-SPEC.md:164`) at `e2b16ed7` (10:13:45), thirty seconds later. `E381`'s step 0 already checks for this element's `run_phase 181` (`docs/elements/specs/E381-router-hop-way-fields-hoptable-SPEC.md:126`, `:371`, `:403`) | **constrains:** Phase 181 by the earlier claim; `E387` moves (the session's, outside this file). Step 0 re-greps `Phase 181` and `run_phase 181` and stops while a SPEC other than this one and `E381` claims it; the line cut against the index's copy |

- **Constraints carried into §3:** the order `E342`, `E341`, then this
  element; P1's `mark` half conditional on `E385`; hand-built grants under
  `the`; the rows fixture linear-clean; no `(total)`; A1 judging the compile
  alone; no `MAP.md` line; `grf-` and `ggr-`; fixtures under
  `tools/test/samples/e401/`; N1 on `E341`'s census form with its residue
  module, needle a `Str` literal; the `JUDGE=` line; Phase 181 cut against
  the index.
- **Refusals:** none. Every target admits Shape A with A1.

**Prior art.** The design's rows stand: FD-46 (`records/findings.md:852`)
gates at descriptor formation with per-client keys, which `:620` refuses for
the grant; FD-71 (`:2667`) is the macaroon, a bearer token the service mints,
and `:627`'s secure form; FD-88 (`:3482`) pins the constant-time path rule. This
stage queried `records/findings.md` for `timingsafe`, `CRYPTO_memcmp`,
`memcmp`, `constant.time compar`, `ConstantTimeCompare` and `subtle`. Two hits
bear on the compare: FD-92 §6 records the Rust `subtle` crate and libsodium's
`crypto_verify` as not read (`:3574`), and FD-133 §4 records XKCP checking its
start tag with `memcmp` and that `E244`'s check owes the constant-time compare
any tag check owes (`:4401`). No pinned source states how a published
constant-time compare treats operands of unequal length, which is the question
the width guard answers. Owed research, non-blocking: OpenSSL's
`CRYPTO_memcmp`, BSD's `timingsafe_bcmp`, libsodium's `crypto_verify_16` and
Go's `crypto/subtle` compare, pinned for their treatment of length. The SPEC
rests on FD-88's rule and the tree's own `tag-eq`; the gate's form is a row
per behavior with a run mutant on each, as `records/author-calls.md:549`
rules.

## 3. Change plan (ordered, commit-sized)

Every compile, probe and phase run below goes through
`tools/contain/contain.sh` at the cap the VM admits, one heavy job at a time,
and starts only when the session lifts the hold on builds.

### Step 0: the base check

- **Target:** none written.
- **Change:** at the build's HEAD confirm `E342` and `E341` have landed:
  `run_phase 139` and `run_phase 138` in `tools/test/run-tests.sh`, and
  `lib/protocol/shrednet/crypto-form.chiral` tracked and holding
  `(data CryptoForm () (insecure))`. Note whether `E385` has landed
  (`run_phase 174`, `lib/protocol/shrednet/mark.chiral`), for Step 2's P1.
  Re-run §2's name grep (the face, `grf-`, `ggr-`, `gate-grant`, `grant.sh`);
  confirm `lib/protocol/shrednet/grant.chiral`, `tools/test/samples/e401/`,
  `tools/test/census/grant-bytes.chiral`, `prog/gate-grant.chiral` and
  `tools/test/grant.sh` absent; re-grep `Phase 181` and `run_phase 181`, stopping while a SPEC other than
  this one and `E381` claims it (`E387` does at this writing, §2);
  re-read `lib/crypto/poly1305.chiral:27-31` and `:232-239` as §2 cites them,
  and confirm the needles of K6 and K7 each occur once. Any miss stops the run
  and returns to the session.
- **Size:** none.

### Step 1: the grant module

- **Target:** `lib/protocol/shrednet/grant.chiral`, new.
- **Change:** this text. No `module` coordinate, as `E341`'s and `E385`'s
  modules carry none. The header spells no `insecure`. A leaf.

  ```
  ; grant.chiral -- the unsigned grant (E401,
  ; docs/elements/specs/E401-unsigned-grant-sixteen-bearer-bytes-SPEC.md; design
  ; docs/arcs/parts/shrednet-SN25.md). A grant is sixteen bearer bytes the
  ; endpoint chose and handed out, naming no holder (records/author-calls.md:620).
  ; grant-of admits exactly grant-width bytes. grant-bytes is the one exit, for
  ; shrednet/SN22's introduction. grant-same answers false unless both operands
  ; hold grant-width bytes, then calls crypto/poly1305's tag-eq, whose fold reads
  ; all sixteen byte pairs and tests once; the guard closes tag-eq's zero read
  ; past a short operand and its stop at index 16 under a long one. No printed
  ; form. The accepted grants are shrednet/SN27's, revocation shrednet/SN26's,
  ; the secure form and its proof shrednet/SN35's. tag-eq's home is
  ; crypto-primitives/K58's to settle; the import line follows it.

  (import "prelude/prelude")
  (import "protocol/shrednet/crypto-form")
  (import "crypto/poly1305")

  (def grant-crypto-form CryptoForm insecure)
  (def grant-width I64 16)

  (data Grant ((g CryptoForm)) (grant (bs Bytes)))

  (def grant-of (-> Bytes (Maybe (Grant grant-crypto-form)))
    (lam (b)
      (case (=i (blen b) grant-width)
        (true (some (grant b)))
        (false none))))

  (def grant-bytes (-> (0 g CryptoForm) (Grant g) Bytes)
    (lam (g x) (case x ((grant b) b))))

  (def grant-same (-> (0 g CryptoForm) (Grant g) (Grant g) Bool)
    (lam (g x y)
      (case x ((grant a)
        (case y ((grant b)
          (case (and (=i (blen a) grant-width) (=i (blen b) grant-width))
            (true (tag-eq a b))
            (false false))))))))
  ```

  Before the commit: the module compiles inside A1's fixture (Step 3) and
  Phases 138 and 139 run green over it, their printed counts moved by one data,
  one constant and seven names.
- **Size:** S, about 40 lines.

### Step 2: the owed probes, measured

- **Target:** none in the tree; sources and readings in the build run's own
  scratch subfolder, the readings appended to this SPEC as a dated section
  "Build readings" by the build run.
- **Change:** the design's P1 to P7 (`docs/arcs/parts/shrednet-SN25.md:252-266`),
  each placed:
  - **P1** a scratch module importing `prelude/prelude`,
    `protocol/shrednet/crypto-form`, `crypto/poly1305` and
    `protocol/shrednet/grant` loads and compiles natively: exit 0 and a
    non-empty ELF. With `E385` landed, the same with `protocol/shrednet/mark`
    added. Must show also: Phase 139 green over the tree holding the grant
    module, which is the form `E342`'s check takes, since it judges names
    defined under `lib/protocol/shrednet/` against every other site and not a
    composite (§2). Without `E385`, the `mark` half goes to `E381`'s step 0
    (§5).
  - **P2** is row U1. Must show: one issued grant used twice by `grant-same`
    and copied twice into the list an `E27` map holds loads, compiles and runs
    to 42, so `(Grant g)` is unrestricted.
  - **P3** is rows S0, S15 and S17 with mutant K1. Must show: on the base set
    `s0 false`, `s15 false` and `s17 false`, the 17 B row a hand-built
    `"0123456789abcdef!"` against the issued `k16`; and under K1, where
    `grant-same` is bare `tag-eq`, the same rows print `s0 true`, `s15 true`
    and `s17 true`: `tag-eq` matches a 15 B operand against 16 B whose last
    byte is 0 and a 17 B operand equal in its first sixteen bytes. The judge
    reads those exact lines under K1 on every run (Step 5).
  - **P5** is rows W0, W15, W16 and W17. Must show: `none`, `none`, `some`,
    `none`.
  - **P6** is row S5. Must show: a hand-built `"short"` against an issued
    grant of `"short"` and eleven zero bytes prints `s5 false`, and
    `s5 true` under K1.
  - **P7** is Phase 138 and row R1. Must show: Phase 138 green with the
    module under its subject root, its counts moved by one `CryptoForm`-first
    data and one constant; `r1r.blob` refused `load: unknown name secure`, and
    `r1a.blob` running to 42.
  - **P4** compile a scratch blob calling `grant-same`, disassemble the ELF
    with `objdump -d`, and record every conditional branch in `te-fold`,
    `pl-at` and `grant-same` with what its condition reads. Expected: the loop
    branch reads the index, `pl-at`'s read the index and `blen`, the guard's
    the two lengths, and the one data-dependent branch is the final
    `(=i acc 0)`. A branch whose condition reads a byte value elsewhere is a
    finding for `crypto-primitives/K54` (design question 10), recorded and not
    a stop. If the ELF carries no symbol that locates the code, record that,
    and P4 stays `K54`'s named limit.
  - **Size cost** the ELF byte size of A1's fixture against the same fixture
    importing `protocol/shrednet/crypto-form` alone, so `E381` reads what the
    import adds (design Shape A costs, measured there in lines).
- **Size:** none in the tree.

### Step 3: the fixtures

- **Target:** `tools/test/samples/e401/`, new. Each file opens with a one-line
  header naming its rows; none spells `insecure`; names take `grf-`; every
  hand-built grant is `(the (Grant grant-crypto-form) (grant b))`.
  - `rows.chiral`, no `compile-main`; imports `prelude/prelude`, `ports/stdio`,
    `protocol/shrednet/crypto-form`, `protocol/shrednet/grant`. Entry
    `grf-rows` at `(=> I64 I64)` prints the lines below in order, then `end`,
    and answers 0, asserting nothing. Every grant value is bound once and used
    once; an issued grant is unwrapped by `case` on `grant-of`, a `none` arm
    printing `<label> none`. Inputs: `k16` is `"0123456789abcdef"`; `z16` is
    `brepeat (pack-u32 0) 4`; a single zero byte is `bslice (pack-u32 0) 0 1`.
    - `e1 true|false`: `grant-same` of `grant-of k16` and `grant-of` of a
      second `str->bytes "0123456789abcdef"`;
    - `d0`, `d15`: the same against `"x123456789abcdef"` and
      `"0123456789abcdex"`;
    - `w0`, `w15`, `w16`, `w17`: `grant-of` of `""`, `"0123456789abcde"`, `k16`,
      `"0123456789abcdef!"`, rendered `some|none`;
    - `b1 same|differs`: `grant-bytes` of `grant-of k16` against `k16`, by
      `str-eq` over `bytes->str`;
    - `s0`: hand-built `""` against `grant-of z16`;
    - `s5`: hand-built `"short"` against `grant-of` of `"short"` followed by
      eleven zero bytes (`bslice (brepeat (pack-u32 0) 3) 0 11`), P6 with a
      tail `tag-eq` would match;
    - `s15`: hand-built `"0123456789abcde"` against `grant-of` of the same 15 B
      followed by one zero byte;
    - `s17`: hand-built `"0123456789abcdef!"` against `grant-of k16`;
    - `s1515`: two hand-built `"0123456789abcde"`;
    - `s1717`: hand-built `"0123456789abcdef!"` against hand-built
      `"0123456789abcdef?"`.
  - `u1.chiral`: entry `grf-u1`; issues one grant `x` by `grant-of k16`, then
    answers 42 when `grant-same` of `x` with `x` is true and an
    `(Map I64 (List (Pair (Grant grant-crypto-form) I64)))` built by `m-insert`
    under key 1 holding `x` paired with 1 and `x` paired with 2 looks up a
    list of length 2 whose two grants compare true; else 1. Imports add
    `prelude/map` and `prelude/ord`.
  - `r1r.chiral`: one def, `(def grf-r1 (Grant secure) (grant (str->bytes "0123456789abcdef")))`;
    `r1a.chiral` the same at `grant-crypto-form`. The front end appends
    `(def compile-main (-> I64 I64) (lam (n) 42))`.
  - `a1.chiral`: `prelude/prelude`, `protocol/shrednet/crypto-form`,
    `protocol/shrednet/grant`;
    `(target grf-svc (require grf-run (-> I64 I64)))`, `grf-run` answering 1
    when `grant-of k16` is `some`, `(profile grf-p (ports) (target grf-svc))`,
    no `(total)`. The front end appends a `compile-main` calling `grf-run`.
  - `n1-bytes.chiral`: one def calling `grant-bytes`, read only by the census
    walk under K13, never compiled.
- **Size:** M, about 110 lines over six files.

### Step 4: the residue module

- **Target:** `tools/test/census/grant-bytes.chiral`, new.
- **Change:** a header naming N1, its rule (every `grant-bytes` site outside
  the grant module is listed with its reason) and its first expected owner
  (`shrednet/SN22`'s encoder), and `(def grant-bytes-entries (List GjEntry) nil)`,
  on `tools/test/census/gate-reach.chiral`'s form and `E341` Step 4's.
- **Size:** S, about 12 lines.

### Step 5: the judge

- **Target:** `prog/gate-grant.chiral`, new.
- **Change:** a raw entry module, entry `gate-grant-main`, importing
  `prelude/prelude`, `prelude/list`, `prelude/string`, `ports/ports`,
  `runtime/proc`, `evidence/expect`, `evidence/gate-judge`, `surface/sexp`, and
  the residue key `grant-bytes` (Step 4's module, found under the
  `tools/test/census` root `judge_build` adds, `tools/test/judge.sh:47`, as
  `prog/gate-registration.chiral:75` imports `gate-reach`; the key is a `Str`
  literal and no site); no `protocol/` or `crypto/` module, no `extern` or `porttype`, and no atom
  `insecure` or `grant-bytes`: N1's needle and C1's needles are `Str`
  literals. Names prefixed `ggr-`. Its header lists inputs, rows and mutants,
  as `prog/gate-refine-empty.chiral:1-35` does. Inputs on stdin: `cc <path>`;
  `scratch <dir>`; `set base <dir>` and `mut <K> <dir>` for every module
  mutant (a set holds `rows.blob`, `u1.blob`, `r1r.blob`, `r1a.blob`,
  `a1.blob` and the `grant.chiral`, `poly1305.chiral` and `crypto-form.chiral`
  sources it was resolved over); `walk base <path>` per tracked file and
  `walk K13 <path>` per file of K13's list; `readings <path>`; `mode full`.

  Each blob compiles as a child,
  `/bin/sh -c '"$0" <"$1" >"$2" && chmod +x "$2"' <cc> <blob> <elf>`, through
  `gj-run-argv`, then runs as a child, as `E385` Step 5 does. Rows over one
  set, goldens held as literals:
  - **E1** `e1 true`. **D0** `d0 false`. **D15** `d15 false`.
  - **W0** `w0 none`, **W15** `w15 none`, **W16** `w16 some`, **W17** `w17 none`.
  - **B1** `b1 same`.
  - **S0** `s0 false`, **S5** `s5 false`, **S15** `s15 false`, **S17**
    `s17 false`, **S1515** `s1515 false`, **S1717** `s1717 false`.
  - The rows child must exit 0 with stderr empty and its last line `end`;
    failing that reds every rows line above.
  - **U1** `u1.blob` compiles and runs to 42.
  - **R1** `r1r.blob` exits non-zero with no non-empty ELF and its last
    non-empty stderr line exactly `load: unknown name secure`; `r1a.blob`
    compiles and runs to 42.
  - **A1** `a1.blob` compiles, exit 0 and a non-empty ELF. The ELF is not run.
  - **C1** the set's `grant.chiral` read by `read-all-forms` over
    `gj-read-path`: the body of the `def` named `grant-same` holds exactly one
    `tag-eq` atom, and no form of the module holds an atom among `bget`,
    `bslice`, `pl-at`, `te-fold`, `cc-at`, `cc-u32`, `str-eq`, `bytes->str`,
    `su-cmp-bytes`, `str-cmp`; printed `c1 tag-eq <n> forbidden <n>`, ok at
    `1` and `0`.
  - **N1**, over the `walk base` list alone, on `E385`'s N1 form: every
    `grant-bytes` atom in a file other than exactly
    `<repo>/lib/protocol/shrednet/grant.chiral` is a site, keyed
    `<path>:<head>:<name>:<i>` repo-relative; a file that fails to read or
    parse is a finding. N1 also requires the exempt file in the list with its
    one atom, printed `exempt lib/protocol/shrednet/grant.chiral 1`. Sites and
    `grant-bytes-entries` go to `gj-residue`; any unlisted, stale or unowned
    finding reds N1. The view and the `CR-grant-bytes-<n>` reading are
    `E341`'s and `E385`'s: `measured:` reads
    `files=<n> sites=<n> listed=<n> exempt=1`, then every file holding a site
    as `<path>=<n>s` (none at the first reading), appended under `--record`
    after a green tally, the previous row retired as
    `prog/gate-registration.chiral:1191` does.

  The base set must read every row ok. Under `mode full`, each `mut` set is
  first checked to hold a source different from the base set's (equal reads
  that mutant red as unapplied), then judged by the same row functions, its
  whole red set compared with §4's table. Under K1 the judge also requires
  the six S lines to read `s0 true`, `s5 true`, `s15 true`, `s17 true`,
  `s1515 true` and `s1717 true` exactly, P3's and P6's `tag-eq` half; any
  other reading reds K1. K13 runs N1 over the `walk K13` list. The judge prints one line per row and per mutant and exits 0 only when
  every row is ok and every red set matches.
- **Size:** L, about 260 lines.

### Step 6: the front end

- **Target:** `tools/test/grant.sh`, new.
- **Change:** the header and body of `tools/test/route.sh`: it judges nothing.
  `CC` from `CHIRALITY_COMPILE`, else `bin/chirality-bin`; `judge.sh` sourced;
  `JUDGE="$REPO/prog/gate-grant.chiral"` on one line. A `set_of LIB DIR`
  helper resolves each fixture with `chirality_blob_file "<lib>:$REPO/prog"`,
  appends its `compile-main` (`(grf-rows x)` at `(=> I64 I64)`; `(grf-u1 n)`;
  `42` for the R files; `(grf-run n)` for A1), and copies the three module
  sources from that lib. The base set resolves over `$REPO/lib`. A
  `mutant LABEL FILE NEEDLE REPL` helper copies `lib/` to a scratch directory
  (refusing a symlink), applies the edit with `route.sh`'s `edit`
  (`tools/test/route.sh:46-54`; refused unless the needle matches one line and
  the file changed; a refused edit hands in the base sources, which the judge
  reads red), and resolves its set; §4's module mutants are its calls. The
  walk list is `git ls-files lib prog` filtered to `.chiral`, `.prog` and
  `.port`, plus `lib/protocol/shrednet/grant.chiral` when that list lacks it
  (before Step 1's commit), made absolute; K13's is that list plus
  `tools/test/samples/e401/n1-bytes.chiral`. The judge is built with
  `judge_build "$JUDGE" gate-grant-main "$S/judge"` (`tools/test/judge.sh:16`,
  `:51`; three arguments, as `tools/test/route.sh:110`) and run
  last, its lines on stdin. `--record` passes through to the judge. No
  `timeout` and no stderr file: every deadline is the judge's
  (`records/author-calls.md:546`, `:547`).
- **Size:** M, about 100 lines.

### Step 7: the phase line and the first reading

- **Target:** `tools/test/run-tests.sh`; `records/census-readings.md`.
- **Change:** `run_phase 181 "the unsigned grant: 16 B or none, a width guard before tag-eq, one exit (E401)" grant.sh`
  after the last `run_phase` line, found by name. The patch is cut against the
  index's copy (`git show :tools/test/run-tests.sh`) and staged by
  `git apply --cached`, the line also added to the working copy, so no other
  lane's hunk enters it; the commit takes the whole index only when
  `git diff --cached --name-only` lists this step's paths alone, otherwise
  through a scratch index, `E342`'s procedure. Then `tools/test/grant.sh --record`
  once on the green tree appends `CR-grant-bytes-1` at the end of
  `records/census-readings.md` (append only: rows there are cited by line).
- **Size:** S, one line and one row.

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same
> blob until two consecutive agree, a non-empty check before every `cmp`, a stop
> at `C4`. A comment-only edit counts. Steps 1 and 5 touch leaves outside the
> compiler closure (§2's closure row), so the promoted binary compiles them and
> nothing is promoted (`docs/definitions/working-discipline.md:23`, `:72`); the
> build confirms it by finding no `grant-same` label in the resolved
> `prog/compiler.prog` blob. With no promotion the build takes no promotion
> lock, and Phase 181 runs on the binary HEAD carries. The stage changes
> `lib/`, `prog/` and `tools/` and runs the suite, so it runs as the one gate
> stage live (`docs/decisions/decision-dispatch-cadence.md:56-60`).

## 4. Conformance gate

- **Baseline:** no grant type exists and no phase reads one; `tag-eq` has one
  caller, `aead-open` (`lib/crypto/poly1305.chiral:253`); Phase 181 is absent.
- **Expected:** Phase 181 prints every row ok on the base set and each
  mutant's red set as pinned below. Every needle occurs on one line of its
  file's text in §3 or in `lib/crypto/poly1305.chiral`. The red sets are
  **predicted** from the row arithmetic; the build run measures each and pins
  the measured set in this table before the phase line lands, recording any
  difference from the prediction with its cause.

  | mutant | edit (needle → replacement) | breaks | predicted red set |
  |---|---|---|---|
  | K1 | `grant.chiral`: `(case (and (=i (blen a) grant-width) (=i (blen b) grant-width))` → `(case true` | the width guard: `tag-eq`'s zero read and stop at 16 reach the verdict | S0, S5, S15, S17, S1515, S1717 |
  | K2 | `grant.chiral`: `(true (tag-eq a b))` → `(true (str-eq (bytes->str a) (bytes->str b)))` | an early-exit compare with the same truth table | C1 |
  | K3 | `grant.chiral`: `(case (=i (blen b) grant-width)` → `(case true` | `grant-of` at any width | W0, W15, W17 |
  | K4 | `grant.chiral`: `(case (and (=i (blen a) grant-width) (=i (blen b) grant-width))` → `(case (=i (blen a) (blen b))` | a guard testing equal lengths alone | S1515, S1717 |
  | K5 | `grant.chiral`: `(def grant-width I64 16)` → `(def grant-width I64 16) (def grf-peek (-> Bytes I64) (lam (b) (bget b 0)))` | a byte read in the module | C1 |
  | K6 | `poly1305.chiral` (scratch copy): `(case (<i i 16)` → `(case (<i i 15)` | byte 15 unread | D15 |
  | K7 | `poly1305.chiral` (scratch copy): `(te-fold a b 0 0)` → `(te-fold a b 1 0)` | byte 0 unread | D0 |
  | K8 | `grant.chiral`: `(true (tag-eq a b))` → `(true false)` | no grant matches | E1, U1, C1 |
  | K9 | `grant.chiral`: `(true (some (grant b)))` → `(true none)` | no grant issues | W16, E1, D0, D15, B1, S0, S5, S15, S17, U1 |
  | K10 | `grant.chiral`: `(lam (g x) (case x ((grant b) b))))` → `(lam (g x) (case x ((grant b) (bslice b 0 15)))))` | the exit drops a byte | B1, C1 |
  | K11 | `grant.chiral`: `(grant (bs Bytes))` → `(grant (1 bs Bytes))` | the grant made linear | E1, D0, D15, W0, W15, W16, W17, B1, S0, S5, S15, S17, S1515, S1717, U1, R1, A1: the module's own ω binders of `(Grant g)` refuse (§2 linearity row) |
  | K12 | `grant.chiral`: `(import "crypto/poly1305")` → `(import "crypto/poly1305") (import "protocol/render")` | the composite's empty crossings | A1 |
  | K13 | the walk list gains `tools/test/samples/e401/n1-bytes.chiral` | a `grant-bytes` site outside the module, unlisted | N1 |
  | K14 | `crypto-form.chiral` (scratch copy): `(data CryptoForm () (insecure))` → `(data CryptoForm () (insecure) (secure))` | the kind admits `secure` | R1 |

- **Named phase:** Phase 181, `tools/test/grant.sh`, judged by
  `prog/gate-grant.chiral`.
- **Mutant:** K1 to K14 above, each run by the phase; K13 over the walk, the
  rest over a scratch `lib/`. K1 also reads P3's `tag-eq` half on every run:
  if `tag-eq` gains its own guard in `crypto-primitives/K58`, K1 stops
  reddening and the phase says so.
- **Done when:** the suite is green with Phase 181 reading every row ok and
  every red set matching the table as pinned by the build run,
  `CR-grant-bytes-1` recorded, Phases 31 and 44 unchanged from the baseline,
  Phases 138 and 139 green with this module under their subject root (their
  printed counts move; no row's verdict does), and Step 2's readings appended
  to this SPEC.

## 5. Residue and links

- **Deliberately unbuilt:**
  - The grants an endpoint accepts and where they live: `shrednet/SN27`
    (design question 7). One grant shared or one per asker: `shrednet/SN27`,
    `shrednet/SN26` (question 8).
  - The introduction carrying the grant, the endpoint's call of `grant-same`
    before its half-route forms, and dropping on false with no answer:
    `shrednet/SN22`. Its encoder is N1's first expected residue entry.
  - Revocation: `shrednet/SN26`.
  - The secure form, the byte source drawn through `E215`, and the proof
    without revealing: `shrednet/SN35`; its row text to name the byte source
    (design §7 residue).
  - The constant-time property below the source form: `crypto-primitives/K54`
    and `E60`; P4's reading feeds it, and `K54`'s site list owes `tag-eq`
    beside `f-final`'s select (design §7 residue).
  - Where `tag-eq` lives: `crypto-primitives/K58` part A3, kept importable
    without a crossing or `K55`'s types (design question 11); when it moves,
    this module's import line and the needles of K6 and K7 follow.
  - A hand-built grant through the open constructor: `enforcement/N54`
    (question 12); until then rows S0 to S1717 use it, as P6 does.
  - Residency after use: `E336`'s label (position row 11).
  - Totality: whether a `(total)` profile admits a blob importing
    `crypto/poly1305` is unmeasured and not claimed; the totality line's,
    `checker-core/CK22`, as `E381` homes a router's.
  - The published constant-time compare idioms and their treatment of length:
    owed `research`, non-blocking (§2 prior art).
- **Follow-on:** `E381` consumes `Grant`, `grant-crypto-form` and
  `(grant-same g x y)` at its step 0 and Phase 181 is the phase line it checks
  for. When `E385` has not landed by this build, P1's `mark` half is a row of
  `E381`'s step 0. Any consumer whose composite also holds
  `lib/module/resolve.chiral`, `lib/lowering/upper/lower.chiral` or
  `prog/demo/tomodachi.chiral` meets poly1305's `OpenR` or chacha's `St`
  beside a second definition (§2); no shrednet composite does today.
  `canvas/G7`'s row already consumes this `Grant` and builds no second one
  (`docs/arcs/canvas-arc.md:80`).
- **For the session:** the ledger row names three mutants and no `MAP.md`
  change is needed against the design's size of one row; this SPEC runs
  fourteen mutants and writes no `MAP.md` line (§2).
- **Related:** [[arcs/shrednet-arc]] `SN1` (`E341`), `SN18` (`E381`), `SN16`
  (`E385`), `SN22`, `SN25`, `SN26`, `SN27`, `SN35`, `SN41` (`E342`);
  [[arcs/crypto-primitives-arc]] `K54`, `K58`; [[arcs/parts/shrednet-SN25]];
  [[banks/attack-position]] Shard 11; [[banks/wire]]; [[banks/capability]];
  [[decisions/decision-census-gates]]; FD-46, FD-71, FD-88, FD-92, FD-133.

## 6. SPEC audit, 2026-11-22

**PASS** after ten FIXes, text-level. No author-tier FLAG. Read at `1af09f8f`
against the pack bundle for `E401` at SPEC level, with narrow greps. No
compiler and no `tools/contain/contain.sh` ran: builds are on hold, so every
red set, count and probe reading here stays **predicted** and owed to the
build run, as §3 Step 2 and §4 place them.

- **Citation truth.** `lib/crypto/poly1305.chiral:16-22`, `:27-31`,
  `:232-239`, `:248-253`, `:253`; `chacha.chiral:15-19`; `E341` `:27-40`,
  `:138-154`; `E342` `:18-26`, `:148-162`; `E385` `:67`; `user-refusal.chiral`
  and `.sh:62`; `crypto.sh:150-153`; `status-ledger.md:210`; `map.chiral`;
  `arity.sh:39-44`; `gate-judge.chiral:296-300`; `sexp.chiral:12-16`;
  `gate-registration.chiral:31-38`, `:1191`; `route.sh:39`, `:46-54`;
  `author-calls.md:546-549`, `:620`; FD-46, FD-71, FD-88, FD-92 `:3574`,
  FD-133 `:4401` read as used. The two needles of K6 and K7 each occur once.
  FIX: the design's anchors were twelve lines off (§5 `:188-193`, questions
  `:197-208`, the face `:121-131`, P1 to P7 `:252-266`). FIX: `E381`'s step 0
  is `:118-128`, and it confirms the spelling at step 0, which the §2 row now
  says in place of a recorded spelling. FIX: the `E219` row separated the
  reference refusal from the word refusal (`:61-62`), which reads every
  declared name, and checked this element's names against it.
- **Code-forces honesty.** The design's shape holds unchanged: any width but
  16 refused before `tag-eq`, since `te-fold` stops at index 16; the index
  erased and first; `tag-eq` imported with no crossing and no `E219` refusal.
  FIX: the import row states the 456 lines of ChaCha20 and Poly1305 every
  grant-importing blob carries until `shrednet/SN30` (arc `:198`).
- **Consumers.** `E381` (under re-audit, read only) holds `(Grant g)` in
  `joined-gated` (`:171`), compares by this equality (`:219-221`), and its
  step 0 checks for `grant-same` and `run_phase 181` (`:125-128`, also
  `:371`, `:403`). `canvas/G7` already consumes this `Grant`
  (`docs/arcs/canvas-arc.md:80`). FIX: §5 said `G7`'s narrowing was still owed.
- **Plan sizing.** Each step is one commit; Steps 1 and 5 state the build rule
  and why nothing is promoted. FIX: `judge_build` takes three arguments
  (`judge.sh:16`), and the judge imports its residue key `grant-bytes` under
  the census root (`judge.sh:47`), as `gate-registration.chiral:75` does.
- **Gate soundness.** Fourteen mutants, each with a needle and a run. The red
  sets were checked against the rows one by one. FIX: K8 also reds U1
  (`grant-same x x` false answers 1) and C1 (the body names no `tag-eq`). FIX:
  K9 also reds U1 (no grant issues). FIX: K11 makes the module's own ω binders
  of `(Grant g)` refuse under `E242`, so it reds every row whose child compiles
  the module, not U1 alone; the §2 row names the alternative reading and asks
  the build to record which holds. K1, K2 to K7, K10 and K12 to K14 hold as
  written. FIX: P1 to P7 each state what they must show; P3 carries the 17 B
  row S17 and, under K1, the judge reads the six S lines as `true` exactly, so
  `tag-eq`'s match on short and long operands is shown and not inferred from a
  red.
- **Phase.** Phase 181 was claimed twice: this SPEC at `16e18d7c` and `E387`
  at `e2b16ed7`, thirty seconds later. The earlier claim keeps it, `E381`
  already names it, and Step 0 stops while `E387` still claims 181. Moving
  `E387` is the session's.
- **Residue.** Every `E#` named is minted. Owed research, non-blocking: the
  published constant-time compare idioms and their treatment of length.

**Owed measurements, all at the build:** Step 2's P1 (and its `mark` half,
with `E385` landed or handed to `E381`'s step 0), P4's disassembly, the size
cost in ELF bytes; every row's base reading; each of K1 to K14's red set,
pinned in §4 before the phase line lands, with K11's reading recorded;
Phases 138 and 139's moved counts; `CR-grant-bytes-1`.
